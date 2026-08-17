
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtMultimedia
Rectangle {

    id:metadataRoot
    color: "transparent"

    RowLayout{
        anchors.fill: parent
        spacing: 15
        ListView{
            id:playlistView
            Layout.preferredWidth: parent.width/3
            Layout.preferredHeight: parent.height
            model:playlistmodel
            clip: true
            currentIndex: playlistmanager.currentIndex
            highlightFollowsCurrentItem: true
            highlightMoveDuration: 300
            highlightResizeDuration: 300
            focus: true
            delegate: Rectangle{
            id: playlistDelegate
            width: parent.width
            height: 40
            required property string fileName
             required property string songTitle
             required property string songAlbum
            required property string songImage
            required property int index
            property ItemView listViwe:ListView.view

            Row{
                anchors.fill: parent
                spacing:10
                Image{
                 width: 40
                height: parent.height
                id:coverArt
               // source: songImage
                source: metadataManager.albumArt
                fillMode: Image.PreserveAspectFit
                }

                Column{
                     spacing: 3
                     width: parent.width - 50
                    anchors.verticalCenter: parent.verticalCenter
                    Text {
                        id: name
                        text: songTitle == "" ? fileName : songTitle
                         font.pixelSize: 14
                        color: "#BBBBBB"
                    }
                    Text {

                    text: songAlbum == "" ? "Unknown Album" : songAlbum
                    font.pointSize: 12
                    color: "orange"
                        }
                    }
                 }
            MouseArea{

                             anchors.fill: parent
                             hoverEnabled: true

                             onReleased: {
                                 playlistmodel.setCurrentIndex(index)
                                 // playlistDelegate.listViwe = playlistDelegate.index
                                 playlistView.currentIndex = index
                                 playlistDelegate.color = "white"
                             }

                             onPressed: {
                                 playlistDelegate.color = "gray"
                             }

                             onEntered: {
                                 playlistDelegate.color = "lightgray"
                             }

                             onExited: {
                                 playlistDelegate.color = "white"
                             }

                         }

                     }

                     highlight: Rectangle{
                         color: "orange"
                         width: parent.width
                         height: 40
                         opacity: 0.2
                         z:2
                     }
                 }



                   //Album art Container
                   Rectangle{
                       Layout.alignment: Qt.AlignHCenter
                       Layout.preferredWidth: Math.min(parent.width * 0.7,300)
                       Layout.preferredHeight: Layout.preferredWidth
                       radius: 15
                       color: "#2a2a2a"
                       border.color: "#404040"
                       border.width: 2

                       Image {
                           id: albumArt
                           anchors.fill: parent
                           anchors.margins: 2
                           fillMode: Image.PreserveAspectFit
                           source: metadataManager.albumArt
                           cache: false
                           smooth: true
                       }
                   }

                   //Song information
                   ColumnLayout{
                       Layout.fillWidth: true
                       spacing: 8


                       Text {
                           id:songTitle
                           Layout.alignment: Qt.AlignHCenter
                           text: metadataManager.albumTitle
                           font.pixelSize: 24
                           font.bold: true
                           color: "#ffffff"

                       }

                       Text {
                           id:artistName
                           Layout.alignment: Qt.AlignHCenter
                           text: metadataManager.albumArtist
                           font.pixelSize: 18
                           font.bold:true
                           color: "#b0b0b0"

                       }

                       Text {
                           id:albumName
                           Layout.alignment: Qt.AlignHCenter
                           text: metadataManager.albumName
                           font.pixelSize: 14
                           font.bold:true
                           color: "#909090"

                       }
                   }
               }

           }






