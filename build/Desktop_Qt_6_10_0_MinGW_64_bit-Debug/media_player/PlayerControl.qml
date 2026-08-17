
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Basic

Rectangle{
    radius:15
    color: "#634a52"
    border.color: "#303030"
    border.width: 1


    //Helper function to format time
    function formatTime(millisecond)
    {
        var seconds = Math.floor(millisecond/1000)
        var minutes = Math.floor(seconds/60)
        seconds = seconds % 60
        return (minutes < 10 ? "0" : "") + minutes + ":" + (seconds < 10 ? "0" : "") + seconds
    }


    ColumnLayout{
        anchors.fill: parent
        anchors.margins: 15
        spacing: 20




        //progress ViewSection

        RowLayout{
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            spacing: 20

            Text {

                text: formatTime(playerController.position)
                color: "white"
            }
            Slider {
                id: positionSlider
                from: 0
                to: playerController.duration
                value: playerController.position
                live: false   // stops stuttering

                Layout.fillWidth: true
                Layout.preferredHeight: 16
                onPressedChanged: {
                    if (pressed) {
                        playerController.blockPositionUpdates(true)
                    } else {
                        playerController.seek(value)
                        playerController.blockPositionUpdates(false)
                    }
                }
            }


            Text {

                text: formatTime(playerController.duration)
                color: "white"
            }

            Slider {
                id: volumeSlider
                orientation: Qt.Horizontal
                from: 0
                to: 100
                value: playerController.volume
                Layout.preferredHeight: 10
                Layout.preferredWidth: 150

                onValueChanged: playerController.setVolume(value)

                // CUSTOM BLUE FILL BACKGROUND
                background: Rectangle {
                    radius: 4
                    color: "#dddddd"   // track background (light gray)

                    Rectangle {
                        anchors.left: parent.left
                        // anchors.right: parent.right
                        // anchors.bottom: parent.bottom
                        height: parent.height

                        // Height grows as volume increases
                        width: parent.width * (volumeSlider.value / 100)

                        color: "#1E90FF"   // BLUE FILL
                        radius: 6
                    }
                }







                // FLOATING PERCENTAGE TEXT
                Text {
                    anchors.horizontalCenter: parent.top
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 5
                    text: Math.round(volumeSlider.value) + "%"
                    font.pixelSize: 12
                    color: "#1E90FF"


                }

            }




        }



        //control Buttons Section

        RowLayout{
            Layout.alignment: Qt.AlignHCenter
            spacing: 30
            Layout.fillHeight: true

            RoundButton{
                icon.source:   "qrc:/icons/back.png"
                onClicked: {
                    listManager.prev()
                }



            }
            RoundButton{
                id:playBotton
                icon.source: playerController.isPlaying ? "qrc:/icons/pause.png" :"qrc:/icons/play.png"



                onClicked: {
                    if(playerController.isPlaying)
                    {
                        playerController.pause()
                    }
                    else
                    {
                        playerController.play()
                    }


                }


            }
            RoundButton{
                icon.source:   "qrc:/icons/next.png"
                onClicked: {

                    listManager.next()
                }
            }

            //added new
            RoundButton {
                   id: shuffleButton
                   //text: "Shuffle"
                   icon.source:   "qrc:/icons/shuffle.png"
                   checked: listManager.isShuffleMode()
                   onCheckedChanged: listManager.setShuffleMode(checked)
                   font.pixelSize: 12
                   Layout.alignment: Qt.AlignVCenter
               }

            //addednew
            RoundButton {
                id: muteButton
                icon.source: playerController.muted ? "qrc:/icons/volume-mute.png":"qrc:/icons/volume-mute.png";

                onClicked: {
                    playerController.toggleMute()
                }

                Connections {
                    target: playerController
                    onMutedChanged: {
                        icon.source = playerController.muted ? "qrc:/icons/mute.png" : "qrc:/icons/volume.png"
                    }
                }
            }



        }


    }
}


