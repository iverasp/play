$fn = 150;

track_height  = 12;
track_chamfer = 1.5;

track_plug_radius     = 5.5;
track_plug_neck_width = 5;
track_plug_neck_length = 12;

pin_diameter = 6;
pin_length = 10;

track_plug();

module track_plug(radius = track_plug_radius,
                  neck_w = track_plug_neck_width,
                  neck_l = track_plug_neck_length) {
    translate([neck_l, 0, 0])
        rotate([0, 0, 180]) {
            rotate_extrude(angle = 360) {
                polygon([[0,                       0],
                         [radius - track_chamfer/2, 0],
                         [radius,                   track_chamfer/2],
                         [radius,                   track_height - track_chamfer/2],
                         [radius - track_chamfer/2, track_height],
                         [0,                        track_height]]);
            }
            translate([0, -neck_w/2, 0])
                cube([neck_l, neck_w, track_height]);
        }
    translate([-10, 0, track_height/2])
        rotate([0, 90, 0])
            cylinder(h=pin_length, d=pin_diameter);
}
