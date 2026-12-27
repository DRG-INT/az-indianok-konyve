"""Számítógépes rekonstrukciók Blenderrel (Cycles). Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
import numpy as np
from mathutils import Euler, Vector

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1800, h=1200, minta=80):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 24 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 6
    s.cycles.volume_bounces = 1
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 92
    s.view_settings.view_transform = "AgX"
    s.world = bpy.data.worlds.new("V")
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, atl=0.0, fold=None, emi=None, ero=0):
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if atl:
        b.inputs["Transmission Weight"].default_value = atl
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc = n.new("ShaderNodeTexCoord")
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(tc.outputs["Object"], t.inputs["Vector"])
        if zaj:
            r = n.new("ShaderNodeValToRGB")
            r.color_ramp.elements[0].position = 0.5 - zaj / 2
            r.color_ramp.elements[1].position = 0.5 + zaj / 2
            r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
            r.color_ramp.elements[1].color = (*szin, 1)
            li.new(t.outputs["Fac"], r.inputs["Fac"])
            li.new(r.outputs["Color"], b.inputs["Base Color"])
        if bump:
            t2 = n.new("ShaderNodeTexNoise")
            t2.inputs["Scale"].default_value = skala * 6
            t2.inputs["Detail"].default_value = 8
            li.new(tc.outputs["Object"], t2.inputs["Vector"])
            bu = n.new("ShaderNodeBump")
            bu.inputs["Strength"].default_value = bump
            bu.inputs["Distance"].default_value = 0.1
            li.new(t2.outputs["Fac"], bu.inputs["Height"])
            li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def kepanyag(nev, tomb, durva=0.8, bump=0.0):
    h, w = tomb.shape[:2]
    im = bpy.data.images.new(nev, w, h)
    a = np.ones((h, w, 4), dtype=np.float32)
    a[..., :3] = np.flipud(tomb)
    im.pixels = a.ravel()
    im.pack()
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    t = n.new("ShaderNodeTexImage")
    t.image = im
    b = n["Principled BSDF"]
    li.new(t.outputs["Color"], b.inputs["Base Color"])
    b.inputs["Roughness"].default_value = durva
    if bump:
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        li.new(t.outputs["Color"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def halo(nev, v, f, m, sima=False, uv=None):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    if uv:
        u = me.uv_layers.new()
        for p in me.polygons:
            for k, li in enumerate(p.loop_indices):
                u.data[li].uv = uv[k % len(uv)] if len(uv) < 5 else uv[me.loops[li].vertex_index]
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def csonka(x, y, z, a, b, a2, b2, h, m, nev="kocka"):
    """Csonka gúla: alap a×b, tető a2×b2 (teljes méretek)."""
    v = [(x + s * p / 2, y + t * q / 2, zz) for zz, p, q in ((z, a, b), (z + h, a2, b2)) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    return halo(nev, v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)


def kocka(x, y, z, a, b, h, m):
    return csonka(x, y, z, a, b, a, b, h, m)


def leszed(o, w=0.05, seg=2):
    k = o.modifiers.new("b", "BEVEL")
    k.width, k.segments = w, seg
    return o


def gomb(x, y, z, r, m, sx=1, sy=1, sz=1, n=3):
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=n, radius=r, location=(x, y, z))
    o = bpy.context.object
    o.scale = (sx, sy, sz)
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = True
    return o


def henger(x, y, z, r, h, m, r2=None, n=48, rot=(0, 0, 0), sima=True):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    if sima:
        for p in o.data.polygons:
            p.use_smooth = len(p.vertices) == 4
    return o


def forgat(prof, m, n=96, loc=(0, 0, 0)):
    v = [(r * math.cos(2 * math.pi * i / n), r * math.sin(2 * math.pi * i / n), z) for r, z in prof for i in range(n)]
    f = [(j * n + i, j * n + (i + 1) % n, (j + 1) * n + (i + 1) % n, (j + 1) * n + i) for j in range(len(prof) - 1) for i in range(n)]
    o = halo("forgas", v, f, m, True)
    if m.node_tree and any(x.type == "TEX_IMAGE" for x in m.node_tree.nodes):
        u = o.data.uv_layers.new()
        for p in o.data.polygons:
            for k, li in enumerate(p.loop_indices):
                vi = o.data.loops[li].vertex_index
                i, j = vi % n, vi // n
                uu = i / n + (1 if i == 0 and k in (1, 2) else 0)
                u.data[li].uv = (uu, prof[j][1] / prof[-1][1] if prof[-1][1] else 0)
    o.location = loc
    return o


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut északtól keletre, fok; mag: magasság, fok. +y az észak."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    return o


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tip="POINT", cel=None, meret=1):
    d = bpy.data.lights.new("l", tip)
    d.energy, d.color = w, szin
    if tip == "AREA":
        d.size = meret
    else:
        d.shadow_soft_size = r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    if cel:
        o.rotation_euler = (Vector((x, y, z)) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    return o


def eg(felso, also, ero=1.0, tomb=None):
    n, li = bpy.context.scene.world.node_tree.nodes, bpy.context.scene.world.node_tree.links
    n.clear()
    ki, bg = n.new("ShaderNodeOutputWorld"), n.new("ShaderNodeBackground")
    bg.inputs["Strength"].default_value = ero
    tc = n.new("ShaderNodeTexCoord")
    if tomb is not None:
        h, w = tomb.shape[:2]
        im = bpy.data.images.new("eg", w, h, float_buffer=True)
        a = np.ones((h, w, 4), dtype=np.float32)
        a[..., :3] = np.flipud(tomb)
        im.pixels = a.ravel()
        im.pack()
        t = n.new("ShaderNodeTexEnvironment")
        t.image = im
        li.new(tc.outputs["Generated"], t.inputs["Vector"])
        li.new(t.outputs["Color"], bg.inputs["Color"])
    else:
        s, r = n.new("ShaderNodeSeparateXYZ"), n.new("ShaderNodeValToRGB")
        li.new(tc.outputs["Generated"], s.inputs["Vector"])
        li.new(s.outputs["Z"], r.inputs["Fac"])
        r.color_ramp.elements[0].color, r.color_ramp.elements[1].color = (*also, 1), (*felso, 1)
        r.color_ramp.elements[1].position = 0.8
        r.color_ramp.interpolation = "EASE"
        li.new(r.outputs["Color"], bg.inputs["Color"])
    li.new(bg.outputs["Background"], ki.inputs["Surface"])


def kod_(x, y, z, a, b, h, suruseg, szin=(1, 1, 1), g=0.4):
    m = bpy.data.materials.new("kod")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, s = n.new("ShaderNodeOutputMaterial"), n.new("ShaderNodeVolumeScatter")
    s.inputs["Density"].default_value = suruseg
    s.inputs["Color"].default_value = (*szin, 1)
    s.inputs["Anisotropy"].default_value = g
    li.new(s.outputs[0], ki.inputs["Volume"])
    return kocka(x, y, z, a, b, h, m)


def kamera(hely, cel, mm=35, fst=None, tav=None):
    d = bpy.data.cameras.new("k")
    d.lens = mm
    d.clip_end = 5000
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


def zaj2(h, w, f, mag, okt=6):
    g = np.random.default_rng(mag)
    ki, amp, ossz = np.zeros((h, w)), 1.0, 0
    for _ in range(okt):
        r = g.random((f + 2, f + 2))
        y, x = np.linspace(0, f, h, endpoint=False), np.linspace(0, f, w, endpoint=False)
        yi, xi = y.astype(int), x.astype(int)
        ty, tx = (y - yi)[:, None], (x - xi)[None, :]
        ty, tx = ty * ty * (3 - 2 * ty), tx * tx * (3 - 2 * tx)
        ki += amp * ((r[yi][:, xi] * (1 - tx) + r[yi][:, xi + 1] * tx) * (1 - ty) + (r[yi + 1][:, xi] * (1 - tx) + r[yi + 1][:, xi + 1] * tx) * ty)
        ossz += amp
        amp *= 0.5
        f *= 2
    return ki / ossz


# ---------- növényzet ----------
def lombszin(nev="lomb", a=(0.07, 0.16, 0.03), b=(0.02, 0.06, 0.012)):
    return anyag(nev, a, 0.6, 0.5, 0.35, b)


def fa_halo(mag=14, lombr=5, level=2600, m_l=None, m_t=None, mr=0):
    r = random.Random(mr)
    v, f = [], []
    kozep = [(r.uniform(-1, 1) * lombr * 0.7, r.uniform(-1, 1) * lombr * 0.7, mag - lombr * 0.4 + r.uniform(-0.35, 0.5) * lombr, r.uniform(0.35, 0.6) * lombr) for _ in range(9)]
    for _ in range(level):
        cx, cy, cz, cr = r.choice(kozep)
        d = Vector((r.gauss(0, 1), r.gauss(0, 1), r.gauss(0, 0.8))).normalized() * cr * r.uniform(0.75, 1.05)
        p = Vector((cx, cy, cz)) + d
        e = Euler((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(0, 6.28)))
        me = r.uniform(0.22, 0.45)
        i = len(v)
        for q in ((-me, 0, 0), (0, -me * 0.45, 0.05), (me, 0, 0), (0, me * 0.45, 0.05)):
            w = Vector(q)
            w.rotate(e)
            v.append(p + w)
        f.append((i, i + 1, i + 2, i + 3))
    nl = len(f)
    for j in range(8):
        a = j * math.pi / 4
        for z, rr in ((-1, 0.55), (mag * 0.45, 0.3), (mag * 0.85, 0.12)):
            v.append(Vector((rr * math.cos(a), rr * math.sin(a), z)))
    b0 = nl * 4
    for j in range(8):
        k = (j + 1) % 8
        for s in (0, 1):
            f.append((b0 + j * 3 + s, b0 + k * 3 + s, b0 + k * 3 + s + 1, b0 + j * 3 + s + 1))
    me = bpy.data.meshes.new("fa")
    me.from_pydata([tuple(q) for q in v], [], f)
    me.materials.append(m_l)
    me.materials.append(m_t)
    for i, p in enumerate(me.polygons):
        p.material_index = 0 if i < nl else 1
    return me


def erdo(helyek, m_l=None, m_t=None, mag=14, lombr=5, level=2600, valt=4):
    m_l = m_l or lombszin()
    m_t = m_t or anyag("torzs", (0.16, 0.12, 0.08), 0.9, 0.4, 2)
    fak = [fa_halo(mag * (0.8 + 0.15 * i), lombr * (0.8 + 0.12 * i), level, m_l, m_t, i) for i in range(valt)]
    for x, y, z, s in helyek:
        o = bpy.data.objects.new("fa", rnd.choice(fak))
        o.location, o.scale = (x, y, z), (s, s, s * rnd.uniform(0.9, 1.15))
        o.rotation_euler[2] = rnd.uniform(0, 6.28)
        bpy.context.scene.collection.objects.link(o)


def fu(x0, x1, y0, y1, n, m, h=0.25):
    v, f = [], []
    for _ in range(n):
        x, y, a, hh = rnd.uniform(x0, x1), rnd.uniform(y0, y1), rnd.uniform(0, 6.28), h * rnd.uniform(0.5, 1.3)
        i = len(v)
        dx, dy = 0.02 * math.cos(a), 0.02 * math.sin(a)
        v += [(x - dx, y - dy, 0), (x + dx, y + dy, 0), (x + dy * 4 * rnd.uniform(-2, 2), y + dx * 4, hh)]
        f.append((i, i + 1, i + 2))
    halo("fu", v, f, m)


def mentes(nev):
    s = bpy.context.scene
    s.render.filepath = os.path.join(KI, ("_gyors_" if GYORS else "") + nev + ".jpg")
    bpy.ops.render.render(write_still=True)
    print("KESZ", nev, flush=True)


# ---------- jelenetek ----------


# ---------- közös elemek ----------
def szort(m, attetsz=0.5, szin=(1, 0.7, 0.4)):
    """Átvilágítható bőr, vászon vagy hó: a fény egy része átmegy rajta."""
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    ki = next(x for x in n if x.type == "OUTPUT_MATERIAL")
    t, mi = n.new("ShaderNodeBsdfTranslucent"), n.new("ShaderNodeMixShader")
    t.inputs["Color"].default_value = (*szin, 1)
    mi.inputs[0].default_value = attetsz
    li.new(b.outputs[0], mi.inputs[1])
    li.new(t.outputs[0], mi.inputs[2])
    li.new(mi.outputs[0], ki.inputs["Surface"])
    return m


def terep(m, meret, n, mag, x0=0.0, y0=0.0):
    """Domborzat; mag(x, y) adja a magasságot."""
    xs = np.linspace(-meret / 2, meret / 2, n)
    v = [(x + x0, y + y0, mag(x + x0, y + y0)) for y in xs for x in xs]
    f = [(j * n + i, j * n + i + 1, (j + 1) * n + i + 1, (j + 1) * n + i) for j in range(n - 1) for i in range(n - 1)]
    return halo("terep", v, f, m, True)


def rud(a, b, r, m, r2=None, n=8):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=d.length, location=(a + b) / 2, rotation=d.to_track_quat("Z", "Y").to_euler())
    o = bpy.context.object
    o.data.materials.append(m)
    return o


def lucfeny(mag=16, r=3.2, szint=26, mr=0, m_l=None, m_t=None):
    """Fenyőféle: lelógó ágak emeletekben."""
    q = random.Random(mr)
    v, f, k = [], [], []
    for s in range(szint):
        t = s / szint
        z = mag * (0.1 + 0.88 * t)
        rr = r * (1 - t) ** 0.85 + 0.12
        for _ in range(int(7 + 15 * (1 - t))):
            a = q.uniform(0, 6.28)
            h = rr * q.uniform(0.75, 1.1)
            for j in range(6):
                u0, u1 = j / 6, (j + 1.7) / 6
                w = 0.42 * (1 - u0) + 0.1
                for e in (-1, 1):
                    i = len(v)
                    c, d = math.cos(a), math.sin(a)
                    p0 = (h * u0 * c, h * u0 * d, z - h * 0.35 * u0 * u0)
                    p1 = (h * u1 * c - e * d * w, h * u1 * d + e * c * w, z - h * 0.35 * u1 * u1 - 0.12 - q.uniform(0, 0.18))
                    p2 = (h * u1 * c, h * u1 * d, z - h * 0.35 * u1 * u1)
                    v += [p0, p1, p2]
                    f.append((i, i + 1, i + 2))
                    k.append(0)
    for j in range(7):
        a, b = j * 6.283 / 7, (j + 1) * 6.283 / 7
        i = len(v)
        v += [(0.2 * math.cos(a), 0.2 * math.sin(a), -1), (0.2 * math.cos(b), 0.2 * math.sin(b), -1), (0, 0, mag * 0.97)]
        f.append((i, i + 1, i + 2))
        k.append(1)
    me = bpy.data.meshes.new("luc")
    me.from_pydata(v, [], f)
    me.materials.append(m_l)
    me.materials.append(m_t)
    for p, c in zip(me.polygons, k, strict=True):
        p.material_index = c
    return me


def fenyves(helyek, szin=((0.03, 0.075, 0.035), (0.01, 0.03, 0.015)), mag=16, r=3.2, szint=26):
    m_l = anyag("tu", szin[0], 0.75, 0.5, 0.3, szin[1])
    m_t = anyag("luctorzs", (0.1, 0.07, 0.05), 0.95)
    L = [lucfeny(mag * (0.8 + 0.13 * i), r * (0.85 + 0.1 * i), szint, i, m_l, m_t) for i in range(4)]
    for x, y, z, s in helyek:
        o = bpy.data.objects.new("luc", rnd.choice(L))
        o.location, o.scale = (x, y, z), (s, s, s * rnd.uniform(0.85, 1.2))
        o.rotation_euler[2] = rnd.uniform(0, 6.28)
        bpy.context.scene.collection.objects.link(o)


def viz(m_szin=(0.012, 0.03, 0.036), hullam=0.12, skala=0.9, meret=900, z=0.0):
    m = anyag("viz", m_szin, 0.05)
    n, li = m.node_tree.nodes, m.node_tree.links
    tc, t, bu, mp = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeTexNoise"), n.new("ShaderNodeBump"), n.new("ShaderNodeMapping")
    mp.inputs["Scale"].default_value = (0.35, 1.0, 1.0)
    t.inputs["Scale"].default_value, t.inputs["Detail"].default_value = skala, 4
    bu.inputs["Strength"].default_value, bu.inputs["Distance"].default_value = hullam, 0.2
    li.new(tc.outputs["Object"], mp.inputs["Vector"])
    li.new(mp.outputs["Vector"], t.inputs["Vector"])
    li.new(t.outputs["Fac"], bu.inputs["Height"])
    li.new(bu.outputs["Normal"], n["Principled BSDF"].inputs["Normal"])
    return halo("viz", [(-meret, -meret, z), (meret, -meret, z), (meret, meret, z), (-meret, meret, z)], [(0, 1, 2, 3)], m)


def csillagos(also, felso, ero=1.0, n=1400):
    h, w = 1024, 2048
    t = np.linspace(1, 0, h)[:, None, None] * 2 - 1
    k = np.clip(t, 0, 1) ** 0.38
    a = np.array(also)[None, None] * (1 - k) + np.array(felso)[None, None] * k
    a = np.repeat(a, w, 1).astype(np.float32)
    g = np.random.default_rng(4)
    for y, x, e in zip(g.integers(0, int(h * 0.47), n), g.integers(0, w, n), g.random(n) ** 5, strict=True):
        a[y, x] += 0.25 + 2.2 * e
    eg(None, None, ero, a)


def fust(x, y, z, mag, r=0.5, suru=0.16, dolt=1.5):
    m = bpy.data.materials.new("fust")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, s, t, tc, mr = (n.new(q) for q in ("ShaderNodeOutputMaterial", "ShaderNodeVolumePrincipled", "ShaderNodeTexNoise", "ShaderNodeTexCoord", "ShaderNodeMapRange"))
    t.inputs["Scale"].default_value, t.inputs["Detail"].default_value = 0.9, 6
    mr.inputs["From Min"].default_value, mr.inputs["From Max"].default_value = 0.46, 0.7
    mr.inputs["To Min"].default_value, mr.inputs["To Max"].default_value = 0, suru
    s.inputs["Color"].default_value = (0.75, 0.76, 0.8, 1)
    li.new(tc.outputs["Object"], t.inputs["Vector"])
    li.new(t.outputs["Fac"], mr.inputs["Value"])
    li.new(mr.outputs["Result"], s.inputs["Density"])
    li.new(s.outputs[0], ki.inputs["Volume"])
    P = [(x + dolt * (i / 7) ** 1.6, y, z + mag * i / 7, r * (0.35 + 1.5 * i / 7)) for i in range(8)]
    v = [(a + q * math.cos(j * math.pi / 6), b + q * math.sin(j * math.pi / 6), c) for a, b, c, q in P for j in range(12)]
    f = [(i * 12 + j, i * 12 + (j + 1) % 12, (i + 1) * 12 + (j + 1) % 12, (i + 1) * 12 + j) for i in range(7) for j in range(12)]
    halo("fust", v, [*f, tuple(reversed(range(12))), tuple(range(84, 96))], m)


def alak(x, y, z, m_r, m_b, mag=1.65, rot=0.0):
    """Egyszerű, távoli emberalak takaróban."""
    k = mag / 1.65
    P = [(0.27, 0), (0.29, 0.25), (0.26, 0.6), (0.25, 0.95), (0.27, 1.15), (0.24, 1.3), (0.14, 1.4), (0.075, 1.43), (0.0, 1.44)]
    n = 20
    v = [(x + k * q * math.cos(j * 6.283 / n + rot) * (1 + 0.05 * math.sin(j * 5)), y + k * q * 0.72 * math.sin(j * 6.283 / n + rot), z + k * h) for q, h in P for j in range(n)]
    f = [(i * n + j, i * n + (j + 1) % n, (i + 1) * n + (j + 1) % n, (i + 1) * n + j) for i in range(len(P) - 1) for j in range(n)]
    halo("alak", v, f, m_r, True)
    gomb(x, y, z + k * 1.525, 0.105 * k, m_b, 0.92, 0.95, 1.18, 2)


def kereg(nyir=True, w=2048, h=512):
    """Nyírkéreg képe: vízszintes paraszemölcsök, illesztések gyantával."""
    a = zaj2(h, w, 6, 2, 6)
    b = zaj2(h, w, 40, 5, 3)
    alap = np.array((0.52, 0.33, 0.17)) if nyir else np.array((0.33, 0.25, 0.17))
    k = (alap[None, None] * (0.72 + 0.42 * a[..., None]) * (0.88 + 0.22 * b[..., None])).astype(np.float32)
    g = np.random.default_rng(3)
    for _ in range(2600):
        y, x, q = g.integers(0, h - 14), g.integers(0, w - 3), g.integers(3, 14)
        k[y : y + q, x : x + g.integers(1, 3)] *= 0.62
    for i in range(1, 7):
        x = int(w * i / 7 + g.integers(-20, 20))
        s = (6 + 3 * np.sin(np.arange(h) / 17)).astype(int)
        for y in range(h):
            k[y, x - s[y] : x + s[y]] = (0.03, 0.022, 0.018)
    k[int(h * 0.93) :] *= 0.75
    return np.clip(k, 0, 1)


def kenutest(x=0.0, y=0.0, z=0.0, rot=0.0, hossz=5.2, szel=0.95, dol=0.0):
    """Nyírkéreg kenu: a test, a bordák, a peremek és az evező egy üres tárgyhoz kötve."""
    k = bpy.data.objects.new("kenu", None)
    bpy.context.scene.collection.objects.link(k)
    N, K = 70, 18

    def pt(t, u, be=0.0):
        w = (szel / 2 - be) * max(0.0, 1 - abs(t) ** 2.6) ** 0.75
        zf = 0.4 + 0.34 * abs(t) ** 4.5
        za = be + 0.12 * abs(t) ** 6
        ive = 1 - 0.045 * max(0.0, abs(t) - 0.93) / 0.07 * (1 - abs(u)) * 1.4
        s = math.sin(abs(u) * math.pi / 2) ** 0.72
        c = 1 - math.cos(abs(u) * math.pi / 2) ** 0.75
        return (t * hossz / 2 * ive, math.copysign(w * s, u), za + (zf - za) * c)

    v = [pt(-1 + 2 * i / N, -1 + 2 * j / K) for i in range(N + 1) for j in range(K + 1)]
    uv = [(i / N, abs(-1 + 2 * j / K)) for i in range(N + 1) for j in range(K + 1)]
    f = [(i * (K + 1) + j, (i + 1) * (K + 1) + j, (i + 1) * (K + 1) + j + 1, i * (K + 1) + j + 1) for i in range(N) for j in range(K)]
    me = bpy.data.meshes.new("test")
    me.from_pydata(v, [], f)
    u = me.uv_layers.new()
    for li in me.loops:
        u.data[li.index].uv = uv[li.vertex_index]
    for p in me.polygons:
        p.use_smooth = True
    o = bpy.data.objects.new("test", me)
    o.data.materials.append(kepanyag("kereg", kereg(), 0.7, 0.15))
    bpy.context.scene.collection.objects.link(o)
    so = o.modifiers.new("v", "SOLIDIFY")
    so.thickness = 0.012
    o.parent = k
    fa = anyag("cedrus", (0.5, 0.31, 0.16), 0.65, 0.4, 6, (0.32, 0.18, 0.09))
    for i in range(30):
        t = -0.86 + 1.72 * i / 29
        P = [pt(t, -1 + 2 * j / 12, 0.02) for j in range(13)]
        vv = [(a + e, b, c + 0.012) for a, b, c in P for e in (-0.028, 0.028)]
        q = halo("borda", vv, [(2 * j, 2 * j + 1, 2 * j + 3, 2 * j + 2) for j in range(12)], fa)
        q.modifiers.new("v", "SOLIDIFY").thickness = 0.008
        q.parent = k
    for e in (-1, 1):
        for i in range(40):
            a, b = pt(-0.985 + 1.97 * i / 40, e), pt(-0.985 + 1.97 * (i + 1) / 40, e)
            q = rud(a, b, 0.021, fa)
            q.parent = k
    for t in (-0.62, -0.28, 0.28, 0.62):
        a, b = pt(t, -1), pt(t, 1)
        rud((a[0], a[1], a[2] - 0.02), (b[0], b[1], b[2] - 0.02), 0.024, fa).parent = k
    ev = [rud((-1.0, -0.5, 0.45), (0.45, 0.28, 0.43), 0.017, fa), csonka(0, 0, 0, 0.55, 0.14, 0.5, 0.1, 0.02, fa)]
    ev[1].location, ev[1].rotation_euler = (0.68, 0.4, 0.42), (0, 0, 0.5)
    for q in ev:
        q.parent = k
    k.location, k.rotation_euler = (x, y, z), (dol, 0, rot)
    return k


def part(a, b, c, d, z0=-0.7, mag=1.1, f=0.11):
    """Hullámos partvonalú sziklás félsziget."""
    return lambda x, y: z0 + mag * (2 / (1 + math.exp(-((y - a) + b * math.sin(x * f) + c * math.sin(x * f * 2.7 + 1)) / d)))


# ---------- jelenetek ----------
def _to(w, h, hely, cel, mm, kr=0.55, ky=0.0, minta=160):
    uj(w, h, minta)
    eg((0.1, 0.24, 0.52), (1.0, 0.6, 0.33), 0.95)
    nap(62, 9, 3.4, (1, 0.72, 0.45), 1.5)
    viz()
    kenutest(0, ky, -0.075, kr)
    ko = anyag("szikla", (0.1, 0.085, 0.075), 0.7, 0.5, 1.8, (0.035, 0.032, 0.032), 0.9)
    for x, y, r in ((3.6, 1.4, 0.5), (4.6, 2.3, 0.9), (5.9, 1.6, 0.6), (-3.8, 4.6, 0.55), (5.2, 0.3, 0.32), (3.1, 2.6, 0.3)):
        o = gomb(x, y + ky, -0.12, r, ko, 1.5, 1.1, 0.55, 4)
        o.rotation_euler[2] = x * 2
        dm = o.modifiers.new("d", "DISPLACE")
        te = bpy.data.textures.new("t", "CLOUDS")
        te.noise_scale = 0.6
        dm.texture, dm.strength = te, r * 0.45
    he = []
    m = part(64, 9, 4, 5, -1.2, 2.4, 0.035)
    fold = anyag("fold", (0.09, 0.1, 0.06), 0.95, 0.5, 0.3, (0.04, 0.05, 0.03))
    terep(fold, 460, 90, m, 0, 200)
    for _ in range(900):
        x, y = rnd.uniform(-150, 150), rnd.uniform(50, 175)
        z = m(x, y)
        if z > 0.35:
            he.append((x, y, z - 0.3, rnd.uniform(0.55, 1.2)))
    fenyves(he)
    m2 = part(17, 3, 1, 1.6, -0.9, 1.0, 0.2)

    def m3(x, y):
        return m2(x, y) if x < -9 else -2

    terep(fold, 44, 80, lambda x, y: m3(x, y) - max(0, (x + 14) * 0.4), -30, 34)
    fenyves([(rnd.uniform(-50, -15), rnd.uniform(18, 40), 0.3, rnd.uniform(0.45, 0.8)) for _ in range(38)])
    kod_(0, 120, -0.5, 700, 190, 3, 0.014, (1, 0.9, 0.82))
    kod_(0, 125, 2.4, 700, 170, 4, 0.007, (1, 0.9, 0.82))
    kod_(0, 90, 0, 700, 240, 40, 0.0016, (1, 0.88, 0.78))
    kamera(hely, cel, mm)


def boritokep():
    _to(1700, 2550, (-2.6, -7.8, 2.1), (0.7, 3.5, 1.9), 27, 0.95)
    mentes("boritokep")


def kenu():
    _to(2000, 1330, (-3.4, -6.4, 1.75), (0.5, 2.4, 0.95), 34, 0.38)
    mentes("kenu")


def satorok(L, m_b, m_r, m_f, bev=2200):
    """Tipik: kissé hátradőlő kúp, füstszárny, rudak, ajtó."""
    for i, (x, y, z, s, a) in enumerate(L):
        ca, sa = math.cos(a), math.sin(a)

        def w(p, ca=ca, sa=sa, x=x, y=y, z=z, s=s):
            return (x + s * (p[0] * ca - p[1] * sa), y + s * (p[0] * sa + p[1] * ca), z + s * p[2])

        cs = (0, 0.55, 5.6)  # a csúcs hátrébb van, mint a közép
        n = 40
        v, f = [], []
        for j in range(9):
            t = j / 8 * 0.93
            for q in range(n):
                g = 2 * math.pi * q / n
                hull = 1 + 0.018 * math.cos(g * 14) * (1 - t)
                v.append(w((2.35 * math.cos(g) * (1 - t) * hull + cs[0] * t, 2.55 * math.sin(g) * (1 - t) * hull + cs[1] * t, 0.06 + cs[2] * t)))
        for j in range(8):
            for q in range(n):
                if j < 2 and q in (29, 30):
                    continue
                f.append((j * n + q, j * n + (q + 1) % n, (j + 1) * n + (q + 1) % n, (j + 1) * n + q))
        halo("borit", v, f, m_b[i % len(m_b)], True)
        for q in range(15):
            g = 2 * math.pi * q / 15 + 0.1
            lab = (2.25 * math.cos(g), 2.45 * math.sin(g), 0)
            d = Vector(cs) + Vector((0, 0, 0.05)) - Vector(lab)
            rud(w(lab), w(tuple(Vector(lab) + d * (1.2 + 0.05 * math.sin(q * 5)))), 0.035 * s, m_r, 0.02 * s, 6)
        for e in (-1, 1):
            halo("szarny", [w(p) for p in ((e * 0.1, 0.12, 4.1), (e * 0.2, 0.38, 5.2), (e * 0.95, 0.05, 5.25), (e * 0.7, -0.15, 4.35))], [(0, 1, 2, 3)], m_b[i % len(m_b)])
            rud(w((e * 1.9, 2.2, 0)), w((e * 0.95, 0.05, 5.3)), 0.025 * s, m_r)
        for q in range(7):
            rud(w((-0.16, -1.42 + q * 0.16, 2.05 + q * 0.34)), w((0.16, -1.42 + q * 0.16, 2.05 + q * 0.34)), 0.016 * s, m_r)
        pont(*w((0, 0.1, 0.8)), bev * s, (1, 0.45, 0.14), 0.35)
        gomb(*w((0, 0.1, 0.12)), 0.25 * s, m_f, 1, 1, 0.6)
        fust(*w((0, cs[1] - 0.1, 5.5)), 5.5 * s, 0.28 * s, 0.35, 1.6)


def cimkep():
    uj(2000, 1330, 190)
    csillagos((0.3, 0.15, 0.12), (0.006, 0.02, 0.075), 0.42)
    nap(268, 2.5, 0.25, (1, 0.5, 0.3), 3)
    fold = anyag("fold", (0.16, 0.14, 0.06), 0.95, 0.5, 0.25, (0.08, 0.08, 0.035))
    dz = zaj2(200, 200, 7, 9, 4)

    def mg(x, y):
        i, j = int(np.clip((x + 300) / 3, 0, 199)), int(np.clip((y + 60) / 3, 0, 199))
        return (dz[j, i] - 0.5) * min(max((y - 45) / 60, 0), 1) * 40

    terep(fold, 600, 160, mg, 0, 240)
    halo("sik", [(-60, -30, -0.02), (60, -30, -0.02), (60, 70, -0.02), (-60, 70, -0.02)], [(0, 1, 2, 3)], fold)
    halo("tavol", [(-900, 40, -0.6), (900, 40, -0.6), (900, 1500, -0.6), (-900, 1500, -0.6)], [(0, 1, 2, 3)], fold)
    fu(-26, 26, -10, 26, 90000, anyag("fuszal", (0.24, 0.2, 0.07), 0.8, 0.5, 0.5, (0.12, 0.11, 0.04)), 0.28)
    b = [szort(anyag(f"bor{i}", c, 0.85, 0.35, 1.2, tuple(q * 0.75 for q in c), 0.2), 0.55, (1, 0.62, 0.3)) for i, c in enumerate(((0.62, 0.5, 0.35), (0.68, 0.57, 0.42), (0.55, 0.43, 0.3)))]
    r = anyag("rud", (0.2, 0.13, 0.08), 0.8)
    pf = anyag("parazs", (0.9, 0.3, 0.05), 0.9, emi=(1, 0.3, 0.05), ero=7)
    satorok(
        [
            (-4.6, 5.5, 0, 1.0, 0.35),
            (4.4, 8.5, 0, 1.05, -0.3),
            (-11.5, 15, 0, 0.95, 0.5),
            (0.5, 19, 0, 1.0, 0.05),
            (12.5, 18.5, 0, 1.0, -0.5),
            (-4, 30, 0, 1.0, 0.1),
            (8, 33, 0, 0.95, -0.1),
            (-18, 29, 0, 1, 0.3),
        ],
        b,
        r,
        pf,
        620,
    )
    for i in range(6):
        g = i * 1.05
        rud((0.2 + 0.5 * math.cos(g), 1.6 + 0.5 * math.sin(g), 0.02), (0.2, 1.6, 0.32), 0.05, r)
    gomb(0.2, 1.6, 0.14, 0.24, pf, 1, 1, 0.8)
    pont(0.2, 1.6, 0.6, 130, (1, 0.42, 0.12), 0.25)
    ta = [anyag(f"tak{i}", c, 0.95) for i, c in enumerate(((0.35, 0.06, 0.04), (0.06, 0.1, 0.2), (0.3, 0.22, 0.12)))]
    haj = anyag("haj", (0.02, 0.015, 0.012), 0.6)
    for i, (x, y) in enumerate(((-1.3, 2.5), (1.7, 2.6), (0.5, 3.4), (7.2, 5.4))):
        alak(x, y, 0, ta[i % 3], haj, 1.62, i)
    kamera((0.6, -8.8, 1.55), (0.1, 6, 2.35), 28)
    mentes("cimkep")


def cahokia():
    uj(2000, 1330, 130)
    eg((0.05, 0.2, 0.75), (0.62, 0.7, 0.78), 0.9)
    nap(105, 24, 6.2, (1, 0.86, 0.66), 0.5)
    fu_m = anyag("gyep", (0.13, 0.2, 0.045), 0.95, 0.6, 0.03, (0.06, 0.11, 0.02), 0.3)
    ter = anyag("ter", (0.44, 0.31, 0.16), 0.95, 0.6, 0.035, (0.27, 0.24, 0.09), 0.3)
    agy = anyag("agyag", (0.2, 0.25, 0.06), 0.95, 0.5, 0.06, (0.11, 0.16, 0.035), 0.5)
    nad = anyag("nad", (0.5, 0.38, 0.19), 0.95, 0.5, 2.5, (0.32, 0.23, 0.1), 0.8)
    fal = anyag("tapasz", (0.62, 0.5, 0.34), 0.95, 0.4, 0.8, (0.48, 0.37, 0.23), 0.4)
    fa = anyag("fa", (0.27, 0.19, 0.12), 0.9, 0.4, 2)
    halo("fold", [(-3000, -600, -0.1), (3000, -600, -0.1), (3000, 5000, -0.1), (-3000, 5000, -0.1)], [(0, 1, 2, 3)], fu_m)
    szel = [(-128 + 256 * i / 40, -72) for i in range(40)] + [(128, -72 + 280 * i / 40) for i in range(40)]
    szel += [(128 - 256 * i / 40, 208) for i in range(40)] + [(-128, 208 - 280 * i / 40) for i in range(40)]
    halo("ter", [(x + rnd.uniform(-3, 3), y + rnd.uniform(-2.5, 2.5), 0) for x, y in szel], [tuple(range(160))], ter)

    def haz(x, y, z, a, b, h, rot=0.0):
        o = [
            kocka(0, 0, 0, a, b, h * 0.4, fal),
            halo(
                "teto",
                [(s * a * 0.6, t * b * 0.62, h * 0.36) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))] + [(-a * 0.36, 0, h), (a * 0.36, 0, h)],
                [(0, 1, 5, 4), (2, 3, 4, 5), (1, 2, 5), (3, 0, 4)],
                nad,
            ),
            kocka(0, -b / 2, 0, a * 0.14, 0.15, h * 0.32, fa),
        ]
        for q in o:
            q.location, q.rotation_euler = (x, y, z), (0, 0, rot)

    # Szerzetesek halma: 236 m széles, 291 m mély, négy terasz
    y0 = 225
    for a, b, z, h, dy in ((236, 291, 0, 11, 0), (206, 200, 11, 10, 38), (150, 140, 21, 5.5, 60), (118, 96, 26.5, 4, 66)):
        leszed(csonka(0, y0 + 145 + dy, z, a, b, a - 2.6 * h, b - 2.6 * h, h, agy), 1.2, 2)
    n = 60
    for i in range(n):
        t = i / n
        kocka(0, y0 - 14 + t * 125, t * 30 - 1.2, 15, 125 / n + 0.2, 1.4, fa if i % 2 else ter)
    haz(0, y0 + 212, 30.3, 42, 17, 15)
    haz(-62, y0 + 130, 20.8, 14, 9, 7)
    haz(60, y0 + 135, 20.8, 13, 9, 7)
    for s in (-1, 1):
        for i, y in enumerate((20, 95, 170)):
            a, h = 38 - 3 * i, 8 + 2 * (i == 1)
            leszed(csonka(s * (165 - 6 * i), y, 0, a * 1.3, a, a * 0.8, a * 0.6, h, agy), 0.8, 2)
            haz(s * (165 - 6 * i), y, h, a * 0.5, a * 0.3, 7, 0 if i % 2 else 0.05)
    sarga = anyag("kukorica", (0.24, 0.26, 0.05), 0.95, 0.6, 0.5, (0.1, 0.15, 0.03), 0.9)
    folt = ((-40, -128, 95, 34, 0.03), (92, -122, 90, 40, -0.04), (-262, 40, 80, 90, 0.05), (-300, 190, 100, 80, -0.05), (268, -60, 90, 70, 0.05), (300, 90, 100, 60, -0.06), (420, 260, 120, 80, 0.08))
    for x, y, a, b, q in folt:
        for i in range(int(b / 2.4)):
            o = kocka(0, 0, 0, a, 1.2, rnd.uniform(1.5, 2.1), sarga)
            t = (i - b / 4.8) * 2.4
            o.location, o.rotation_euler = (x - t * math.sin(q), y + t * math.cos(q), 0), (0, 0, q)
    hely = []
    jelolt = [(rnd.choice((-1, 1)) * rnd.uniform(212, 560), rnd.uniform(-60, 640)) for _ in range(420)]
    jelolt += [(rnd.uniform(-260, 300), rnd.uniform(-190, -92)) for _ in range(120)]
    jelolt += [(s * rnd.uniform(140, 186), rnd.uniform(-68, -8)) for s in (-1, 1) for _ in range(30)]
    for x, y in jelolt:  # ne lógjanak egymásba, és ne álljanak a földeken
        if all(math.hypot(x - u, y - v) > 13 for u, v in hely) and all(abs(x - u) > a / 2 + 7 or abs(y - v) > b / 2 + 7 for u, v, a, b, _ in folt):
            hely.append((x, y))
    for x, y in hely:
        haz(x, y, 0, rnd.uniform(6, 9), rnd.uniform(4, 6), rnd.uniform(4.5, 6), rnd.uniform(-0.3, 0.3))
    czs = anyag("colop", (0.4, 0.33, 0.24), 0.95, 0.3, 1.2)
    v, f = [], []
    for s in (-1, 1):
        for i in range(620):
            x, y, r, h = s * (196 + 0.3 * rnd.random()), -80 + i * 0.75, 0.33, 5 + rnd.uniform(-0.3, 0.4)
            k = len(v)
            v += [(x + r * math.cos(j * 1.047), y + r * math.sin(j * 1.047), z) for z in (0, h) for j in range(6)] + [(x, y, h + 0.6)]
            f += [(k + j, k + (j + 1) % 6, k + 6 + (j + 1) % 6, k + 6 + j) for j in range(6)] + [(k + 6 + j, k + 6 + (j + 1) % 6, k + 12) for j in range(6)]
    for i in range(520):
        x, y, r, h = -196 + i * 0.754, -80 + 0.3 * rnd.random(), 0.33, 5 + rnd.uniform(-0.3, 0.4)
        if abs(x - 6) < 5:
            continue
        k = len(v)
        v += [(x + r * math.cos(j * 1.047), y + r * math.sin(j * 1.047), z) for z in (0, h) for j in range(6)] + [(x, y, h + 0.6)]
        f += [(k + j, k + (j + 1) % 6, k + 6 + (j + 1) % 6, k + 6 + j) for j in range(6)] + [(k + 6 + j, k + 6 + (j + 1) % 6, k + 12) for j in range(6)]
    halo("colopok", v, f, czs)
    for i in range(15):  # őrtornyok a fal mentén
        kocka(-196 + i * 28, -83.5, 0, 5, 5, 6.6, czs)
        kocka(-196 + i * 28, -83.5, 6.6, 6, 6, 1.1, nad)
    ru = [anyag(f"r{i}", c, 0.9) for i, c in enumerate(((0.55, 0.42, 0.26), (0.36, 0.1, 0.06), (0.62, 0.55, 0.42), (0.24, 0.16, 0.1)))]
    bor = anyag("bor", (0.28, 0.15, 0.09), 0.7)
    for i in range(170):
        cx, cy = ((-24, 128), (30, 120), (0, 200), (-60, 150), (52, 165))[i % 5]
        x, y = rnd.gauss(cx, 13), rnd.gauss(cy, 12)
        alak(x, y, 0, ru[i % 4], bor, rnd.uniform(1.5, 1.75), rnd.uniform(0, 3))
    for x in (-34, 34):
        rud((x, 170, 0), (x, 170, 15), 0.35, fa, 0.25)
        kocka(x, 170, 14, 1.4, 1.4, 1.6, ru[1])
    he = [(rnd.uniform(-900, 900), rnd.uniform(640, 1300), 0, rnd.uniform(0.9, 1.5)) for _ in range(520)]
    he += [(s * rnd.uniform(225, 600), rnd.uniform(-20, 600), 0, rnd.uniform(0.35, 0.6)) for s in (-1, 1) for _ in range(45)]
    erdo(he, lombszin("lomb", (0.08, 0.15, 0.035), (0.03, 0.07, 0.015)), level=1500, lombr=6, mag=14)
    for x, y in ((-62, 355), (240, 200), (-280, 260), (310, 330), (4, 440)):
        fust(x, y, 26 if abs(x) < 70 else 5, 40, 2.6, 0.03, 16)
    kod_(0, 900, -1, 3000, 1300, 60, 0.00008, (0.9, 0.95, 1))
    kamera((-150, -235, 82), (16, 120, -12), 27)
    mentes("cahokia")


def hosszuhaz():
    uj(2000, 1330, 130)
    eg((0.13, 0.3, 0.68), (0.9, 0.76, 0.6), 0.8)
    nap(235, 24, 4.0, (1, 0.86, 0.66), 0.7)
    gy = anyag("gyep", (0.2, 0.2, 0.075), 0.95, 0.5, 0.12, (0.13, 0.12, 0.05), 0.4)
    ta = anyag("tap", (0.33, 0.26, 0.17), 0.95, 0.5, 0.2, (0.24, 0.18, 0.11), 0.4)
    ke = kepanyag("szilkereg", kereg(False, 1024, 512), 0.95, 0.6)
    fa = anyag("ru", (0.3, 0.22, 0.14), 0.9, 0.3, 2)
    sot = anyag("sotet", (0.012, 0.01, 0.008), 1)
    halo("fold", [(-900, -80, -0.05), (900, -80, -0.05), (900, 1500, -0.05), (-900, 1500, -0.05)], [(0, 1, 2, 3)], gy)
    halo("udvar", [(-46, 14, 0), (46, 14, 0), (46, 100, 0), (-46, 100, 0)], [(0, 1, 2, 3)], ta)

    def hh(x, y, L, rot, w=6.4, h=6.2):
        iv = [(-w / 2, 0), (-w / 2, h * 0.32)] + [(-w / 2 * math.cos(q * math.pi / 12), h * 0.4 + h * 0.6 * math.sin(q * math.pi / 12)) for q in range(1, 12)] + [(w / 2, h * 0.32), (w / 2, 0)]
        T = Euler((0, 0, rot)).to_matrix()

        def g(p):
            return Vector((x, y, 0)) + T @ Vector(p)

        N = int(L / 1.6)
        for i in range(N):
            ya, yb = -L / 2 + i * L / N, -L / 2 + (i + 1) * L / N + 0.12
            v, f, u = [], [], []
            for j in range(len(iv) - 1):
                k = len(v)
                e = 0.05 + rnd.uniform(0, 0.05)
                (a, b), (c, d) = iv[j], iv[j + 1]
                v += [g((a * (1 + e / 3), ya, b + e)), g((a * (1 + e / 3), yb, b + e)), g((c, yb, d + e * 0.4)), g((c, ya, d + e * 0.4))]
                f.append((k, k + 1, k + 2, k + 3))
                q, r = rnd.random() * 0.7, rnd.random() * 0.6
                u += [(q, r), (q + 0.3, r), (q + 0.3, r + 0.35), (q, r + 0.35)]
            me = halo("kereg", v, f, ke)
            uvl = me.data.uv_layers.new()
            for li in me.data.loops:
                uvl.data[li.index].uv = u[li.vertex_index]
            if i % 2 == 0:
                for j in range(len(iv) - 1):
                    rud(g((iv[j][0] * 1.045, ya, iv[j][1] + 0.12)), g((iv[j + 1][0] * 1.045, ya, iv[j + 1][1] + 0.12)), 0.05, fa, n=5)
        for j in (1, 4, 7, 10):
            rud(g((iv[j][0] * 1.07, -L / 2, iv[j][1] + 0.16)), g((iv[j][0] * 1.07, L / 2, iv[j][1] + 0.16)), 0.045, fa, n=5)
        for s in (-1, 1):
            veg = halo("veg", [g((a, s * L / 2 * 0.995, b)) for a, b in iv], [tuple(range(len(iv)))], ke)
            uvl = veg.data.uv_layers.new()
            for li in veg.data.loops:
                a, b = iv[li.vertex_index]
                uvl.data[li.index].uv = (a / w + 0.5, b / h)
            q = csonka(0, 0, 0, 1.5, 0.12, 1.3, 0.12, 2.1, sot)
            q.location, q.rotation_euler = g((0, s * L / 2, 0)), (0, 0, rot)
            for e in (-0.33, -0.16, 0.16, 0.33):
                rud(g((e * w, s * (L / 2 + 0.05), 0)), g((e * w, s * (L / 2 + 0.05), h * 0.75)), 0.05, fa, n=5)
        for i in range(1, N, 4):
            c = g((0, -L / 2 + i * L / N, h))
            q = csonka(0, 0, 0, 1.1, 0.9, 1.3, 1.0, 0.25, ke)
            q.location, q.rotation_euler = c, (0, 0, rot)
            fust(c.x, c.y, c.z + 0.2, 9, 0.5, 0.12, 4)

    hh(-14, 46, 38, 0.25)
    hh(4, 60, 44, 0.12)
    hh(23, 50, 34, -0.12)
    hh(-32, 70, 30, 0.4)
    hh(36, 76, 30, -0.3)
    v, f = [], []
    for sor in (0, 1):
        for i in range(720):
            g = math.pi * 2 * i / 720
            if sor == 0 and 4.62 < g < 4.76:
                continue
            q = 1 + sor * 0.02
            x, y, r, h = 54 * q * math.cos(g), 57 + 44 * q * math.sin(g), 0.16, 5.4 + rnd.uniform(-0.6, 0.5)
            if sor and 4.55 < g < 4.62:
                continue
            k = len(v)
            dx, dy = rnd.uniform(-0.15, 0.15), rnd.uniform(-0.15, 0.15)
            v += [(x + r * math.cos(j * 1.047) + dx * z / h, y + r * math.sin(j * 1.047) + dy * z / h, z) for z in (0, h) for j in range(6)] + [(x + dx, y + dy, h + 0.45)]
            f += [(k + j, k + (j + 1) % 6, k + 6 + (j + 1) % 6, k + 6 + j) for j in range(6)] + [(k + 6 + j, k + 6 + (j + 1) % 6, k + 12) for j in range(6)]
    halo("palank", v, f, anyag("colop", (0.36, 0.29, 0.21), 0.95, 0.4, 1.5, (0.22, 0.17, 0.12)))
    # kukorica
    kz, ks = anyag("kukorica", (0.24, 0.26, 0.07), 0.7, 0.5, 0.7, (0.38, 0.29, 0.1)), anyag("cimer", (0.5, 0.37, 0.16), 0.9)

    def tolevel(mr):
        q = random.Random(mr)
        v, f, k = [], [], []
        hh_ = 2.3
        for j in range(4):
            a, b = j * 1.571, (j + 1) * 1.571
            i = len(v)
            v += [(0.025 * math.cos(a), 0.025 * math.sin(a), 0), (0.025 * math.cos(b), 0.025 * math.sin(b), 0), (0, 0, hh_)]
            f.append((i, i + 1, i + 2))
            k.append(0)
        for j in range(11):
            a, z, L = q.uniform(0, 6.28), 0.3 + j * 0.17, q.uniform(0.55, 0.85)
            P = [(L * t, z + L * (0.9 * t - 1.35 * t * t)) for t in (0, 0.33, 0.66, 1)]
            for (r0, z0), (r1, z1), w0, w1 in zip(P, P[1:], (0.03, 0.05, 0.035), (0.05, 0.035, 0.0), strict=False):
                i = len(v)
                c, d = math.cos(a), math.sin(a)
                v += [(r0 * c - w0 * d, r0 * d + w0 * c, z0), (r0 * c + w0 * d, r0 * d - w0 * c, z0), (r1 * c + w1 * d, r1 * d - w1 * c, z1), (r1 * c - w1 * d, r1 * d + w1 * c, z1)]
                f.append((i, i + 1, i + 2, i + 3))
                k.append(0)
        for _ in range(7):
            a, i = q.uniform(0, 6.28), len(v)
            v += [(0, 0, hh_ - 0.05), (0.02, 0, hh_ - 0.05), (0.16 * math.cos(a), 0.16 * math.sin(a), hh_ + 0.32)]
            f.append((i, i + 1, i + 2))
            k.append(1)
        me = bpy.data.meshes.new("kuk")
        me.from_pydata(v, [], f)
        me.materials.append(kz)
        me.materials.append(ks)
        for p, c in zip(me.polygons, k, strict=True):
            p.material_index = c
        return me

    T = [tolevel(i) for i in range(6)]
    for i in range(-34, 35):
        for j in range(20):
            x, y = i * 1.25 + rnd.uniform(-0.15, 0.15), -19 + j * 1.45 + rnd.uniform(-0.15, 0.15)
            if abs(x - 2 - y * 0.05) < 2.2 or (x + 0) ** 2 / 54**2 + (y - 57) ** 2 / 44**2 < 1.12:
                continue
            for _ in range(3):
                o = bpy.data.objects.new("kuk", rnd.choice(T))
                o.location = (x + rnd.uniform(-0.2, 0.2), y + rnd.uniform(-0.2, 0.2), 0)
                o.rotation_euler, s = (rnd.uniform(-0.08, 0.08), rnd.uniform(-0.08, 0.08), rnd.uniform(0, 6.28)), rnd.uniform(0.8, 1.1)
                o.scale = (s, s, s)
                bpy.context.scene.collection.objects.link(o)
    tk = anyag("tok", (0.75, 0.32, 0.05), 0.5)
    for _ in range(60):
        x, y = rnd.uniform(-25, 25), rnd.uniform(-19, 8)
        if abs(x - 2 - y * 0.05) > 2.3:
            gomb(x, y, 0.13, rnd.uniform(0.12, 0.2), tk, 1, 1, 0.75, 2)
    fu(-3, 6, -22, 14, 26000, anyag("fuszal", (0.24, 0.24, 0.08), 0.85), 0.18)
    ru = [anyag(f"r{i}", c, 0.9) for i, c in enumerate(((0.5, 0.38, 0.24), (0.1, 0.13, 0.22), (0.34, 0.08, 0.06)))]
    bo = anyag("bor", (0.25, 0.14, 0.09), 0.7)
    for i, (x, y) in enumerate(((2.4, 5), (1.2, 7), (-6, 22), (9, 24), (3, 19))):
        alak(x, y, 0, ru[i % 3], bo, 1.65, i)
    dz = zaj2(160, 160, 5, 11, 4)
    terep(
        anyag("domb", (0.12, 0.13, 0.05), 0.95, 0.5, 0.05, (0.2, 0.11, 0.035)),
        1600,
        160,
        lambda x, y: (dz[int(np.clip((y - 120) / 10, 0, 159)), int(np.clip((x + 800) / 10, 0, 159))] - 0.42) * 110 * min(max((y - 170) / 260, 0), 1) - 0.5,
        0,
        920,
    )
    osz = [((0.1, 0.17, 0.04), (0.04, 0.08, 0.02)), ((0.42, 0.17, 0.035), (0.22, 0.07, 0.015)), ((0.45, 0.28, 0.05), (0.25, 0.14, 0.02))]
    for i, (a, b) in enumerate(osz):
        he = [(x, y, -0.3, s) for x, y, s in ((rnd.uniform(-190, 190), rnd.uniform(112, 230), rnd.uniform(0.7, 1.25)) for _ in range(110 if i == 0 else 55))]
        erdo(he, lombszin(f"l{i}", a, b), level=1700, lombr=5, mag=14)
    kod_(0, 300, -1, 1400, 500, 60, 0.0003, (0.95, 0.95, 1))
    kamera((5, -30, 19), (0, 46, 1.5), 30)
    mentes("hosszuhaz")


def deszkahaz():
    uj(2000, 1330, 130)
    eg((0.5, 0.56, 0.62), (0.74, 0.77, 0.79), 0.95)
    nap(200, 42, 1.6, (1, 0.96, 0.9), 9)
    kav = anyag("kavics", (0.24, 0.235, 0.22), 0.7, 0.6, 1.6, (0.12, 0.12, 0.115), 0.9)
    terep(kav, 190, 170, lambda x, y: -1.2 + 2.9 / (1 + math.exp(-(y - 2 - 1.2 * math.sin(x * 0.12)) / 3.2)) + 0.06 * math.sin(x * 3.1) * math.sin(y * 2.7), 0, 75)
    viz((0.03, 0.045, 0.05), 0.2, 1.2, 700, -0.55)
    for _ in range(700):
        x, y = rnd.uniform(-22, 22), rnd.uniform(-2, 11)
        z = -1.2 + 2.9 / (1 + math.exp(-(y - 2 - 1.2 * math.sin(x * 0.12)) / 3.2))
        gomb(x, y, z, rnd.uniform(0.05, 0.22), kav, 1.3, 1, 0.6, 1)
    de = [anyag(f"deszka{i}", c, 0.8, 0.5, 1.3, tuple(q * 0.55 for q in c), 0.5) for i, c in enumerate(((0.27, 0.22, 0.18), (0.32, 0.26, 0.2), (0.23, 0.195, 0.17), (0.3, 0.23, 0.17)))]
    ger = anyag("gerenda", (0.24, 0.17, 0.12), 0.8, 0.4, 1.5)
    vor, fek = anyag("voros", (0.3, 0.05, 0.03), 0.8, 0.4, 2), anyag("fekete", (0.02, 0.02, 0.022), 0.7)

    def dh(x, y, w, L, z=1.65, eh=3.1, gh=5.6):
        n = int(w / 0.62)
        for i in range(n):
            a = -w / 2 + (i + 0.5) * w / n
            for yy in (0, L):
                hm = eh + (gh - eh) * (1 - abs(a) / (w / 2))
                kocka(x + a, y + yy + rnd.uniform(-0.03, 0.03), z - 0.4, w / n * 0.97, 0.09, hm + 0.4 + rnd.uniform(-0.06, 0.03), rnd.choice(de))
        n = int(L / 0.7)
        for i in range(n):
            for s in (-1, 1):
                kocka(x + s * w / 2, y + (i + 0.5) * L / n, z - 0.4, 0.09, L / n * 0.97, eh + 0.35, rnd.choice(de))
                a = s * w / 2 * 1.07
                e = rnd.uniform(0, 0.07)
                dy0, dy1 = y - 0.5 + i * (L + 1) / n, y - 0.5 + (i + 1.12) * (L + 1) / n
                ze = z + eh - (gh - eh) * 0.07 + e
                halo("tetodeszka", [(x + a, dy0, ze), (x + a, dy1, ze), (x, dy1, z + gh + 0.08 + e), (x, dy0, z + gh + 0.08 + e)], [(0, 1, 2, 3)], rnd.choice(de)).modifiers.new(
                    "v", "SOLIDIFY"
                ).thickness = 0.07
        for a in (-w * 0.25, w * 0.25):
            hm = eh + (gh - eh) * 0.5
            rud((x + a, y - 0.9, z + hm - 0.05), (x + a, y + L + 0.9, z + hm - 0.05), 0.3, ger, n=14)
        gomb(x, y - 0.06, z + 0.95, 0.62, fek, 1, 0.12, 1.5)
        kocka(x, y - 0.09, z + 2.3, w * 0.86, 0.05, 0.16, vor)
        kocka(x, y - 0.09, z + 2.62, w * 0.7, 0.05, 0.1, fek)
        kocka(x, y + L * 0.45, z + gh, 1.6, 1.4, 0.25, de[1])
        fust(x, y + L * 0.5, z + gh + 0.2, 10, 0.55, 0.14, 4)

    dh(-11.5, 14, 11.5, 14)
    dh(2.6, 15.5, 12.5, 15)
    dh(17, 17, 11.5, 14)
    dh(-26, 18, 11, 13)
    dh(31, 19, 11.5, 13)

    def oszlop(x, y, h):
        """Sima emlékoszlop, tetején a vendégségeket számláló gyűrűkkel."""
        henger(x, y, 1.3, 0.44, h, ger, 0.34, 28)
        for i in range(5):
            henger(x, y, 1.3 + h + i * 0.34, 0.46, 0.27, (de[1], vor)[i % 2], 0.46, 28)
        henger(x, y, 1.3 + h + 1.7, 0.5, 0.16, de[0], 0.5, 28)

    oszlop(-4.4, 12.6, 5.6)
    oszlop(10.6, 14, 6.8)
    oszlop(-19.5, 15.5, 5)
    ck = anyag("cedrus", (0.2, 0.12, 0.075), 0.6, 0.4, 1.5, (0.1, 0.06, 0.04))

    def dugout(x, y, z, rot, L=8.5):
        N, v, f = 40, [], []
        for i in range(N + 1):
            t = -1 + 2 * i / N
            w = 0.72 * max(0, 1 - abs(t) ** 2.8) ** 0.8
            zf = 0.75 + 0.75 * max(0, t) ** 5 + 0.35 * max(0, -t) ** 5
            for j in range(9):
                u = -1 + j / 4
                v.append((t * L / 2, w * math.copysign(abs(u) ** 0.6, u), 0.25 * abs(t) ** 6 + (zf - 0.25 * abs(t) ** 6) * abs(u) ** 2.6))
        for i in range(N):
            for j in range(8):
                a = i * 9 + j
                f.append((a, a + 9, a + 10, a + 1))
        o = halo("dugout", v, f, ck, True)
        o.modifiers.new("v", "SOLIDIFY").thickness = 0.07
        o.location, o.rotation_euler = (x, y, z), (0.05, 0.03, rot)

    dugout(-7.6, 5.2, 0.95, 1.9)
    dugout(5.2, 4.6, 0.85, 1.2, 9.5)
    dugout(12.5, 6.4, 1.15, 1.35)
    ru = [anyag(f"r{i}", c, 0.9) for i, c in enumerate(((0.3, 0.22, 0.14), (0.42, 0.36, 0.27), (0.25, 0.06, 0.05)))]
    ha = anyag("kalap", (0.36, 0.28, 0.16), 0.9)
    for i, (x, y) in enumerate(((-0.6, 9.3), (0.4, 9.9), (9.0, 9.2))):
        alak(x, y, 1.45, ru[i], ha, 1.66, i)
        henger(x, y, 1.45 + 1.58, 0.26, 0.2, ha, 0.05, 20)
    he = [(rnd.uniform(-95, 95), 40 + 85 * rnd.random() ** 1.4, 1.2, rnd.uniform(0.9, 1.75)) for _ in range(620)]
    fenyves(he, ((0.035, 0.08, 0.04), (0.012, 0.035, 0.02)), 19, 3.6)
    kod_(0, 95, 0, 400, 120, 46, 0.0065, (0.96, 0.98, 1))
    kod_(0, 60, 12, 400, 130, 30, 0.004, (0.96, 0.98, 1))
    kamera((-3.4, -8.6, 2.5), (1.6, 14, 4.3), 26)
    mentes("deszkahaz")


def iglu():
    uj(2000, 1330, 220)
    csillagos((0.16, 0.2, 0.32), (0.006, 0.014, 0.05), 0.6, 2200)
    nap(250, 7, 0.32, (0.55, 0.68, 1), 4)
    ho = anyag("ho", (0.82, 0.87, 0.95), 0.75, 0.0, bump=0.25, skala=1.4)
    dz = zaj2(220, 220, 26, 5, 4)
    n2_ = zaj2(220, 220, 9, 6, 3)

    def mg(x, y):
        i, j = int(np.clip((x + 60) / 120 * 219, 0, 219)), int(np.clip((y + 20) / 120 * 219, 0, 219))
        r = math.hypot(x, y - 3)
        return ((dz[j, i] - 0.5) * 0.5 + (n2_[j, i] - 0.5) * 0.7) * min(max((r - 2.6) / 4, 0), 1)

    terep(ho, 120, 260, mg, 0, 40)
    halo("tavol", [(-900, 80, 0), (900, 80, 0), (900, 1800, 0), (-900, 1800, 0)], [(0, 1, 2, 3)], ho)
    tomb = szort(anyag("hotomb", (0.84, 0.88, 0.95), 0.7, 0.0, bump=0.35, skala=2.2), 0.42, (1, 0.8, 0.55))
    R, H, y0 = 2.1, 1.95, 3.0
    fordul, db = 6.6, 0
    s = 0.0
    while s < fordul:
        e0 = s / fordul * math.pi / 2
        r = R * math.cos(e0)
        if r < 0.28:
            break
        nb = max(5, int(2 * math.pi * r / 0.72))
        for i in range(nb):
            ss = s + i / nb
            a0, a1 = 2 * math.pi * ss + 0.012 / r, 2 * math.pi * (s + (i + 1) / nb) - 0.012 / r
            f0, f1 = min(ss / fordul, 1) * math.pi / 2, min((ss + 0.985) / fordul, 1) * math.pi / 2
            aa = (a0 + a1) / 2 % (2 * math.pi)
            if s < 1 and abs(aa - 4.712) < 0.32:
                continue
            v = []
            for q in (1.0, 0.9):
                for a, g in ((a0, f0), (a1, f0), (a1, f1), (a0, f1)):
                    v.append((R * q * math.cos(g) * math.cos(a), y0 + R * q * math.cos(g) * math.sin(a), H * q * math.sin(g) - 0.1))
            leszed(halo("t", v, [(0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)], tomb), 0.02, 2)
            db += 1
        s += 1
    leszed(henger(0, y0, H * 0.93 - 0.1, 0.36, 0.16, tomb, 0.3, 8, sima=False), 0.03)
    # bejárati folyosó: két boltívsor
    for j in range(3):
        yy = y0 - R - 0.95 + j * 0.44
        for i in range(5):
            a0, a1 = math.pi * i / 5 + 0.012, math.pi * (i + 1) / 5 - 0.012
            v = [(q * 0.62 * math.cos(a), yy + e, q * 0.78 * math.sin(a)) for q in (1, 0.74) for a, e in ((a0, 0), (a1, 0), (a1, 0.43), (a0, 0.43))]
            leszed(halo("b", v, [(0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)], tomb), 0.02, 2)
    pont(0, y0 + 0.2, 0.55, 210, (1, 0.55, 0.2), 0.12)
    pont(0, y0 - R + 0.2, 0.3, 9, (1, 0.55, 0.2), 0.1)
    fa = anyag("fa", (0.2, 0.13, 0.08), 0.8)
    for e in (-0.32, 0.32):
        rud((3.0 + e, -0.6, 0.12), (3.9 + e, 2.4, 0.12), 0.04, fa)
        rud((3.0 + e, -0.6, 0.12), (2.86 + e, -1.05, 0.42), 0.04, fa)
    for i in range(8):
        t = 0.08 + i * 0.12
        rud((2.6 + 0.9 * t, -0.6 + 3 * t, 0.2), (3.4 + 0.9 * t, -0.6 + 3 * t, 0.2), 0.03, fa)
    rud((-1.75, 0.9, 0), (-1.6, 1.0, 1.7), 0.022, fa)
    kamera((-2.7, -6.2, 1.25), (0.35, 3, 1.25), 30)
    mentes("iglu")


if __name__ == "__main__":
    for n in ARG:
        if not n.startswith("--"):
            globals()[n]()
