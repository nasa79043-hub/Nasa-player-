              language: _selectedLang,
              isLocal: true,
            ),
          );
        }
      }
    });
  }

  void _addOwnerVideo() {
    final title = _titleController.text.trim();
    final link = _linkController.text.trim();
    if (title.isEmpty || link.isEmpty) return;

    setState(() {
      _videos.insert(
        0,
        SimpleVideo(
          title: title,
          pathOrUrl: link,
          language: _newVideoLang,
          isLocal: false,
        ),
      );
    });
    
