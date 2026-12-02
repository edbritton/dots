.pragma library

// Corner rounding presets: radius stays 10 when rounding is on; the power
// moves the curve from plain circular corners to Apple's continuous shape.
// "Off" means no rounding at all (radius 0; Hyprland clamps power to >= 2.0).
var cornerStyles = [
  { name: "Off",       rounding: 0,  power: 2.0 },
  { name: "Circle",    rounding: 10, power: 2.0 },
  { name: "Squircle",  rounding: 10, power: 4.0 },
  { name: "macOS",     rounding: 10, power: 5.0 }
]

var powerFloor = 2.0
var powerCeil = 10.0

var maxGap = 64
var gapStep = 1

var padFloor = 0
var padCeil = 64