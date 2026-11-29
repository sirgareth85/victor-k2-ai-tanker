# Handley Page Victor K2 – AI tanker for DCS World

An AI-flown Victor K2 tanker for DCS World. It refuels probe-equipped aircraft from its two
underwing Mk 20B hose-and-drogue pods, one receiver on each wing.

## Features

- Two refuelling points (left and right wing pods), probe-and-drogue, for AI and player receivers.
- Hoses trail and wind back in, and the baskets swing with the receiver's probe.
- Pod signal lamps on the tail of each pod show the refuelling state, as on DCS's other drogue tankers.
- Nav lights, anti-collision beacons and landing lamps.
- TACAN beacon support and a radio you can set in the Mission Editor.
- RAF hemp livery.

## Download

Get the latest zip from the [Releases](../../releases) page. The zip is laid out for OvGME, and you can also
install it by hand.

## Installing

### With OvGME

1. In OvGME, set up a configuration whose game root is your DCS Saved Games folder (usually
   `C:\Users\<you>\Saved Games\DCS`, or `DCS.openbeta` on older installs).
2. Put `Victor_K2_AI_Tanker.zip` in that configuration's mods folder (leave it zipped).
3. Enable **Victor_K2_AI_Tanker** in OvGME.

### By hand

1. Open the zip and go into `Victor_K2_AI_Tanker\Mods\tech\`.
2. Copy the **Victor K2** folder to `Saved Games\DCS\Mods\tech\`. Create the `tech` folder if it's missing.

   You should end up with `Saved Games\DCS\Mods\tech\Victor K2\entry.lua`.

### Updating

Remove the old version first (disable it in OvGME, or delete the old `Victor K2` folder), then install the
new one.

## Using it in a mission

1. In the Mission Editor, add an aircraft group and choose the **Victor K2** (task **Refueling**). It's
   listed with the tankers. There are two versions:
   - **Victor K2**: the real Mk 20B hose, about 18 m.
   - **Victor K2 (Long Hose)**: ED's standard 25.7 m hose, as on the KC-130 and KC-135MPRS. The baskets trail
     about 7.5 m further back, as receivers used to ED's tankers expect.
2. Give it an **Orbit** or a route at your chosen refuelling height and speed, with a **Tanker** task.
3. Optional: add an **Activate Beacon** (TACAN) action so receivers can find it, and set its radio
   frequency (default 251.000 AM).

In flight, call the tanker on its frequency and join one of the wing pods. Both pods can refuel at once.

### Multiplayer

Every player on the server needs the mod installed. Players without it can't see or use the tanker.

## Known limitations

- AI only. It can't be flown by a player.
- The real K2's centre (fuselage) hose isn't modelled. Only the two wing pods refuel.
- Pushing the basket all the way back towards the pod doesn't break contact as it does on ED's tankers. Stay
  in the normal refuelling position.
- There's no picture for the Mission Editor unit list yet.

## Version history

See [CHANGELOG.md](CHANGELOG.md).
