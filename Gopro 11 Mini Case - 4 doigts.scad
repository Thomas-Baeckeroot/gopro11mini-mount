// GoPro HERO11 Mini – boîtier TPU avec fixation 4 doigts
//   en haut : doigt TPU | 2 pieds GoPro | doigt TPU   –   en bas : les 3 doigts du support du drone
// Base : "GoPro hero 11 mini mount" par Krejouche (Printables 1053934, CC BY-NC 4.0)
//
// Fichier requis dans le même dossier : gopro11mini_case_body.stl
//   (le boîtier d'origine sans ses doigts, fond fermé)
//
// Repère (mm) : z vers le haut, la caméra repose sur z = 9.6, sa face arrière est à x = -11.4,
//               elle est centrée en y = 0 ; l'axe de la vis est parallèle à y.
// Rendu : F6, puis Fichier > Exporter > 3MF (ou STL).

/* [Doigts TPU du boîtier] */
ecart_doigts    = 19.0;   // écart intérieur entre les 2 doigts TPU = largeur extérieure des 3 doigts du support
epaisseur_doigt = 5.0;    // épaisseur de chaque doigt TPU
rayon_doigt     = 7.5;    // rayon du bout arrondi
diametre_trou   = 5.2;    // trou pour vis M5
doigt_x_arriere = -8.95;  // début de l'attache sous le fond (x)
doigt_x_avant   = 16.5;   // fin de l'attache sous le fond (x)

/* [Axe de vis = pieds GoPro dépliés] */
axe_sous_camera    = 9.6;   // dessous de la caméra -> axe du trou
axe_depuis_arriere = 11.4;  // face arrière de la caméra -> axe du trou

/* [Ouverture du fond pour les pieds GoPro] */
ouverture_x_arriere    = -8.0;
ouverture_x_avant      = 16.5;
ouverture_demi_largeur = 9.45;  // = demi-largeur du support (18,9 / 2) ; garder < ecart_doigts / 2

/* [Qualité] */
$fn = 96;

/* [Hidden] */
// Constantes du boîtier d'origine (ne pas modifier)
fond_camera_z    = 9.6;    // dessus du fond, où repose la caméra
dessous_fond_z   = 8.0;    // dessous du fond
arriere_camera_x = -11.4;  // face intérieure de la paroi arrière

axe_x = arriere_camera_x + axe_depuis_arriere;
axe_z = fond_camera_z - axe_sous_camera;

module corps() import("gopro11mini_case_body.stl", convexity = 10);

// Profil d'un doigt dans le plan XZ (en 2D : x -> X, y -> Z).
// Le petit rectangle du haut est noyé de 1 mm dans le fond pour bien souder le doigt.
module profil_doigt() {
    hull() {
        translate([axe_x, axe_z]) circle(r = rayon_doigt);
        translate([doigt_x_arriere, dessous_fond_z])
            square([doigt_x_avant - doigt_x_arriere, 1.0]);
    }
}

// Doigt occupant y ∈ [y0, y0 + epaisseur_doigt]
module doigt(y0)
    translate([0, y0 + epaisseur_doigt, 0])
        rotate([90, 0, 0])
            linear_extrude(height = epaisseur_doigt) profil_doigt();

difference() {
    union() {
        corps();
        doigt(ecart_doigts / 2);
        doigt(-ecart_doigts / 2 - epaisseur_doigt);
    }
    // Trou de vis (traverse les 2 doigts TPU)
    translate([axe_x, 0, axe_z])
        rotate([90, 0, 0]) cylinder(d = diametre_trou, h = 100, center = true);
    // Ouverture du fond pour que les pieds GoPro se déplient
    translate([ouverture_x_arriere, -ouverture_demi_largeur, dessous_fond_z - 1])
        cube([ouverture_x_avant - ouverture_x_arriere,
              2 * ouverture_demi_largeur,
              fond_camera_z - dessous_fond_z + 2]);
}
