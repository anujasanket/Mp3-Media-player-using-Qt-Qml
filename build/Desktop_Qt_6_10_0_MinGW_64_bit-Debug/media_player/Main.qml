

import QtQuick
import QtQuick.Controls //for add button
import QtQuick.Layouts

ApplicationWindow {
    id: playerwindow
    width: 800
    height: 600
    visible: true
    title: qsTr("Anuja Media Player")

    background: Rectangle{
                gradient: Gradient{

                   GradientStop { position: 0.5; color: "#7ecbff" }   // soft sky blue
                }
    }

    // MediaController{
    //     id : playerController
    // }

    ColumnLayout{
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        //Metadata Display area

        MediaData{
            id:metadata
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignTop | Qt.AlignHCenter

        }
        //Playback Controls
        PlayerControl{
            id:playcontrol
            Layout.fillWidth: true
            Layout.preferredHeight: 200
            Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter

        }
    }
}

