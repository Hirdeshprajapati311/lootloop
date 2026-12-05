import 'dart:io';

import 'package:lootloop_app/models/list_media.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

class PhotoShowcaseSection extends StatefulWidget {
  const PhotoShowcaseSection({super.key});

  @override
  State<PhotoShowcaseSection> createState() => _PhotoShowcaseSectionState();
}

class _PhotoShowcaseSectionState extends State<PhotoShowcaseSection> {
  // Unified list for both photos and videos
  final List<ListingMedia> _media = [];
  static const int _maxMedia = 10;

  final ImagePicker _picker = ImagePicker();

  // --- MEDIA PICKING LOGIC ---

  Future<void> _pickVideo(ImageSource source) async {
    if (_media.length >= _maxMedia) return;

    final video = await _picker.pickVideo(
      source: source,
      maxDuration: const Duration(seconds: 10),
    );

    if (video == null) return;

    setState(() {
      _media.add(ListingMedia(file: video, isVideo: true));
    });
  }

  Future<void> _pickFromGallery() async {
    final remaining = _maxMedia - _media.length;
    if (remaining <= 0) return;

    final selectedPhotos = await _picker.pickMultiImage();

    if (selectedPhotos.isEmpty) return;

    setState(() {
      // Add only up to the remaining limit
      _media.addAll(
        selectedPhotos
            .take(remaining)
            .map((file) => ListingMedia(file: file, isVideo: false)),
      );
    });

    if (selectedPhotos.length > remaining && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You can upload a maximum of 10 items.')),
      );
    }
  }

  Future<void> _capturePhoto() async {
    if (_media.length >= _maxMedia) return;

    final photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (photo == null) return;

    setState(() {
      _media.add(ListingMedia(file: photo, isVideo: false));
    });
  }

  void _removeMedia(int index) {
    setState(() {
      _media.removeAt(index);
    });
  }

  void _showPickerOptions() {
    if (_media.length >= _maxMedia) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You have reached the 10 item limit.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF252630),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.photo_library_outlined,
                    color: Color(0xFFC9A6FF),
                  ),
                  title: const Text(
                    'Choose from Gallery',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickFromGallery();
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.camera_alt_outlined,
                    color: Color(0xFFC9A6FF),
                  ),
                  title: const Text(
                    'Take a Photo',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _capturePhoto();
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.video_library_outlined,
                    color: Color(0xFFC9A6FF),
                  ),
                  title: const Text(
                    'Choose Video',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickVideo(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.videocam_outlined,
                    color: Color(0xFFC9A6FF),
                  ),
                  title: const Text(
                    'Record Video',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickVideo(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- UI BUILDERS ---

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SECTION HEADER
        Row(
          children: [
            const Icon(
              Icons.photo_library_outlined,
              color: Color(0xFFFF966B),
              size: 22,
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Photos & Showcase',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF263B38),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_media.length} / $_maxMedia Added',
                style: const TextStyle(
                  color: Color(0xFF45E0AC),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // HORIZONTAL MEDIA GALLERY
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _media.length + 1, // +1 for the "Add" button
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              // If it's the last item, show the Add button
              if (index == _media.length) {
                return _buildAddMediaTile();
              }

              // Otherwise, show the photo/video
              return _buildMediaTile(media: _media[index], index: index);
            },
          ),
        ),
      ],
    );
  }

  // SELECTED MEDIA TILE (Photo or Video)
  Widget _buildMediaTile({required ListingMedia media, required int index}) {
    return SizedBox(
      width: 155,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. PHOTO OR VIDEO PLACEHOLDER
            if (media.isVideo)
              Container(
                color: Colors.black54,
                child: const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    color: Colors.white,
                    size: 42,
                  ),
                ),
              )
            else
              Image.file(File(media.file.path), fit: BoxFit.cover),

            // 2. BOTTOM GRADIENT & LABEL
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xDD000000)],
                  ),
                ),
                child: Text(
                  index == 0
                      ? (media.isVideo ? 'Cover Video' : 'Cover Photo')
                      : (media.isVideo
                          ? 'Video ${index + 1}'
                          : 'Photo ${index + 1}'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // 3. REMOVE BUTTON
            Positioned(
              top: 8,
              right: 8,
              child: InkWell(
                onTap: () => _removeMedia(index),
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xDD111111),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 17),
                ),
              ),
            ),

            // 4. COVER INDICATOR (Only for index 0)
            if (index == 0)
              const Positioned(
                bottom: 35,
                right: 8,
                child: Icon(
                  Icons.check_circle,
                  color: Color(0xFF39D9A5),
                  size: 21,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ADD MEDIA TILE (The + Button)
  Widget _buildAddMediaTile() {
    final isLimitReached = _media.length >= _maxMedia;

    return InkWell(
      onTap: isLimitReached ? null : _showPickerOptions,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 155,
        decoration: BoxDecoration(
          color: const Color(0xFF20212B),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFF343540)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(13),
              decoration: const BoxDecoration(
                color: Color(0xFF302B3E),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_a_photo_outlined,
                color: Color(0xFFD0B3FF),
                size: 25,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isLimitReached ? 'Limit Reached' : 'Add Media',
              style: const TextStyle(
                color: Color(0xFFE7E2ED),
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 3),
            const Text(
              'Photo or 10s Video',
              style: TextStyle(color: Color(0xFFA49BAD), fontSize: 11),
            ),
            const SizedBox(height: 9),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF34313F),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isLimitReached
                    ? '10 / 10'
                    : 'Up to ${_maxMedia - _media.length} more',
                style: const TextStyle(
                  color: Color(0xFFBDB3CB),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
