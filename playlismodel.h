#ifndef PLAYLISMODEL_H
#define PLAYLISMODEL_H
#include<QDir>

#include <QObject>
#include <QTextStream>
#include <QImage>
#include <QBuffer>
#include <QByteArray>

#include <taglib/fileref.h>
#include <taglib/tag.h>
#include <taglib/apetag.h>
#include <taglib/id3v2tag.h>
#include <taglib/mpegfile.h>
#include <taglib/attachedpictureframe.h>
#include <QModelIndex>

struct SongItem {
    QString filePath;
    QString fileName;
    QString songTitle;
    QString songAlbum;
    QString songArtist;
    QString songImage;
};


class PlaylisModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum Roles {
        FilePathRole = Qt::UserRole + 1,
        FileNameRole,
        SongTitleRole,
        SongAlbumRole,
        SongArtistRole,
        SongImageRole
    };
    explicit PlaylisModel(QObject *parent = nullptr);
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;



    Q_INVOKABLE QString getSongAt(int index);
    int songCount()const;
    int getCurrentIndex() const;
    void setCurrentIndex(int index);
    void loadPlaylist(QString Songpath);
    void populatemodel(QString song);
    void savePlaylist();
    QString coverArtImage(QString song);




signals:
    void playlistUpdated();
    void currentIndexChanged(int index);

private:
    QStringList songList;
    QString songDir;
    QList<SongItem> playlist;
    int currentIndex;
    QString songPath;
};

#endif // PLAYLISMODEL_H
