/* Schermate mostrate durante l'installazione di SecDebDroneOS.
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Rectangle { anchors.fill: parent; color: "#04060b"; z: -2 }
    Image {
        anchors.fill: parent
        source: "sfondo.png"
        fillMode: Image.PreserveAspectCrop
        z: -1
    }

    Timer {
        interval: 18000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    component Pagina : Slide {
        property string titolo: ""
        property string testo: ""
        anchors.fill: parent
        Column {
            anchors.centerIn: parent
            width: Math.min(parent.width - 80, 560)
            spacing: 14
            Image {
                source: "logo.png"
                width: 96; height: 96
                smooth: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Text {
                text: titolo
                color: "#22ff88"
                font.pixelSize: 24; font.bold: true
                width: parent.width
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
            }
            Text {
                text: testo
                color: "#d5e0e8"
                font.pixelSize: 15
                lineHeight: 1.35
                width: parent.width
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }

    Pagina {
        titolo: "Benvenuto in SecDebDroneOS"
        testo: "L'installazione prosegue da sola e richiede pochi minuti. Intanto, ecco che cosa troverai nel sistema."
    }
    Pagina {
        titolo: "Droni e telemetria"
        testo: "QGroundControl, MAVProxy e gli strumenti per i log PX4 sono già pronti. Collega il flight controller e verifica l'ambiente con il comando sddo-check."
    }
    Pagina {
        titolo: "Sicurezza, forense e radio"
        testo: "Metasploit, Wireshark, Autopsy, GNU Radio e molti altri. Usali solo su sistemi tuoi o per cui hai un'autorizzazione scritta."
    }
    Pagina {
        titolo: "Prudente fin dall'inizio"
        testo: "SSH e Tailscale sono installati ma spenti. Attivi SSH con sddo-ssh-enable, Tailscale con systemctl. Le guide sono nella cartella Guide della tua home."
    }
    Pagina {
        titolo: "Un progetto libero"
        testo: "Ideato da Fabio Carletti aka Ryuw e basato su Debian. Segnalazioni e contributi sono benvenuti su github.com/fabiocarlettiryuw/secdebdroneos"
    }
}
