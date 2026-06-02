import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/profile_model.dart';

class ProfileDialogTheme {
  static const Color navy = Color(0xFF130160);
  static const Color orange = Color(0xFFFF9228);
  static const Color background = Color(0xFFE5E5E5);
  static const Color itemColor = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF150B3D);
  static const Color textGray = Color(0xFF524B6B);
  static const Color border = Color(0xFFE6E5EE);

  static InputDecoration inputDecoration({
    required String labelText,
    String? hintText,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      labelStyle: GoogleFonts.inter(
        color: textGray,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: GoogleFonts.inter(
        color: textGray.withValues(alpha: 0.5),
        fontSize: 13,
      ),
      filled: true,
      fillColor: Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: navy, width: 1.5),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// 1. Edit Profile Info Dialog (Name, Email, Location, Followers, etc.)
// ──────────────────────────────────────────────────────────
class EditInfoDialog extends StatefulWidget {
  final ProfileInfoModel currentInfo;
  const EditInfoDialog({super.key, required this.currentInfo});

  @override
  State<EditInfoDialog> createState() => _EditInfoDialogState();
}

class _EditInfoDialogState extends State<EditInfoDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _locCtrl;
  late final TextEditingController _followersCtrl;
  late final TextEditingController _followingCtrl;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.currentInfo.name);
    _emailCtrl = TextEditingController(text: widget.currentInfo.email);
    _locCtrl = TextEditingController(text: widget.currentInfo.location);
    _followersCtrl = TextEditingController(text: widget.currentInfo.followers);
    _followingCtrl = TextEditingController(text: widget.currentInfo.following);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Chỉnh sửa thông tin',
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.bold,
          color: ProfileDialogTheme.navy,
          fontSize: 18,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Họ và tên'),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _emailCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Email / Mã số SV'),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _locCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Địa chỉ'),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _followersCtrl,
                      decoration: ProfileDialogTheme.inputDecoration(labelText: 'Followers'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _followingCtrl,
                      decoration: ProfileDialogTheme.inputDecoration(labelText: 'Following'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: ProfileDialogTheme.navy,
            side: const BorderSide(color: ProfileDialogTheme.navy),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text('HỦY'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final newInfo = widget.currentInfo.copyWith(
                name: _nameCtrl.text,
                email: _emailCtrl.text,
                location: _locCtrl.text,
                followers: _followersCtrl.text,
                following: _followingCtrl.text,
              );
              Navigator.pop(context, newInfo);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ProfileDialogTheme.navy,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            minimumSize: const Size(80, 44),
          ),
          child: const Text('LƯU'),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// 2. About Me Dialog
// ──────────────────────────────────────────────────────────
class AboutMeDialog extends StatefulWidget {
  final String currentText;
  const AboutMeDialog({super.key, required this.currentText});

  @override
  State<AboutMeDialog> createState() => _AboutMeDialogState();
}

class _AboutMeDialogState extends State<AboutMeDialog> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.currentText);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About me',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                color: ProfileDialogTheme.navy,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ctrl,
              maxLines: 6,
              style: GoogleFonts.inter(fontSize: 14, color: ProfileDialogTheme.textDark),
              decoration: InputDecoration(
                hintText: 'Tell me about you...',
                hintStyle: GoogleFonts.inter(color: ProfileDialogTheme.textGray.withValues(alpha: 0.5)),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: ProfileDialogTheme.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: ProfileDialogTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: ProfileDialogTheme.navy, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, _ctrl.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ProfileDialogTheme.navy,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('SAVE'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ProfileDialogTheme.navy,
                      side: const BorderSide(color: ProfileDialogTheme.navy),
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// 3. Work Experience / Education Dialog
// ──────────────────────────────────────────────────────────
class WorkEducationDialog extends StatefulWidget {
  final bool isEducation;
  final int? itemId;
  final String title;
  final String sub;
  final String duration;

  const WorkEducationDialog({
    super.key,
    required this.isEducation,
    this.itemId,
    this.title = '',
    this.sub = '',
    this.duration = '',
  });

  @override
  State<WorkEducationDialog> createState() => _WorkEducationDialogState();
}

class _WorkEducationDialogState extends State<WorkEducationDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _subCtrl;
  late final TextEditingController _durationCtrl;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.title);
    _subCtrl = TextEditingController(text: widget.sub);
    _durationCtrl = TextEditingController(text: widget.duration);
  }

  @override
  Widget build(BuildContext context) {
    final titleLabel = widget.isEducation ? 'Chuyên ngành' : 'Chức vụ';
    final subLabel = widget.isEducation ? 'Tên trường học' : 'Tên công ty';
    final pageTitle = widget.itemId == null
        ? (widget.isEducation ? 'Thêm học vấn' : 'Thêm kinh nghiệm')
        : (widget.isEducation ? 'Sửa học vấn' : 'Sửa kinh nghiệm');

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            pageTitle,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.bold,
              color: ProfileDialogTheme.navy,
              fontSize: 18,
            ),
          ),
          if (widget.itemId != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () {
                Navigator.pop(context, {'action': 'delete'});
              },
            ),
        ],
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: titleLabel),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _subCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: subLabel),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _durationCtrl,
                decoration: ProfileDialogTheme.inputDecoration(
                  labelText: 'Thời gian',
                  hintText: 'VD: Jan 2015 - Feb 2022 • 5 Years',
                ),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: ProfileDialogTheme.navy,
            side: const BorderSide(color: ProfileDialogTheme.navy),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text('HỦY'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'action': 'save',
                'title': _titleCtrl.text,
                'sub': _subCtrl.text,
                'duration': _durationCtrl.text,
              });
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ProfileDialogTheme.navy,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            minimumSize: const Size(80, 44),
          ),
          child: const Text('LƯU'),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// 4. Skills Dialog (Preset list: Leadership, Teamwork, etc.)
// ──────────────────────────────────────────────────────────
class SkillsDialog extends StatefulWidget {
  final List<String> currentSkills;
  const SkillsDialog({super.key, required this.currentSkills});

  @override
  State<SkillsDialog> createState() => _SkillsDialogState();
}

class _SkillsDialogState extends State<SkillsDialog> {
  late List<String> _selectedSkills;
  final List<String> _presets = [
    'Leadership',
    'Teamwork',
    'Visionary',
    'Target oriented',
    'Consistent',
    'Good communication skills',
    'English',
    'Responsibility',
    'Problem solving',
    'Critical thinking',
    'Time management',
    'Adaptability',
  ];

  @override
  void initState() {
    super.initState();
    _selectedSkills = List.from(widget.currentSkills);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Skill',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                color: ProfileDialogTheme.navy,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 14),
            if (_selectedSkills.isNotEmpty) ...[
              Text(
                'Đã chọn:',
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: ProfileDialogTheme.textGray),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: _selectedSkills.map((skill) {
                  return Chip(
                    label: Text(skill),
                    backgroundColor: ProfileDialogTheme.orange.withValues(alpha: 0.15),
                    labelStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ProfileDialogTheme.orange,
                    ),
                    side: const BorderSide(color: ProfileDialogTheme.orange),
                    deleteIcon: const Icon(Icons.close, size: 14, color: ProfileDialogTheme.orange),
                    onDeleted: () {
                      setState(() {
                        _selectedSkills.remove(skill);
                      });
                    },
                  );
                }).toList(),
              ),
              const Divider(height: 24, color: ProfileDialogTheme.border),
            ],
            Text(
              'Gợi ý kỹ năng:',
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: ProfileDialogTheme.textGray),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 180),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: _presets.map((skill) {
                    final isSelected = _selectedSkills.contains(skill);
                    return ChoiceChip(
                      label: Text(skill),
                      selected: isSelected,
                      selectedColor: ProfileDialogTheme.navy,
                      backgroundColor: Colors.grey[100],
                      labelStyle: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : ProfileDialogTheme.textDark,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            if (!_selectedSkills.contains(skill)) {
                              _selectedSkills.add(skill);
                            }
                          } else {
                            _selectedSkills.remove(skill);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, _selectedSkills);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ProfileDialogTheme.navy,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('SAVE'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ProfileDialogTheme.navy,
                      side: const BorderSide(color: ProfileDialogTheme.navy),
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// 5. Languages Dialog
// ──────────────────────────────────────────────────────────
class LanguagesDialog extends StatefulWidget {
  final List<String> currentLangs;
  const LanguagesDialog({super.key, required this.currentLangs});

  @override
  State<LanguagesDialog> createState() => _LanguagesDialogState();
}

class _LanguagesDialogState extends State<LanguagesDialog> {
  late List<String> _selectedLangs;
  final List<String> _presets = [
    'English',
    'German',
    'Spanish',
    'Mandarin',
    'Italy',
    'Vietnamese',
    'Japanese',
    'Korean',
    'French',
    'Russian',
  ];

  @override
  void initState() {
    super.initState();
    _selectedLangs = List.from(widget.currentLangs);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Language',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                color: ProfileDialogTheme.navy,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 14),
            if (_selectedLangs.isNotEmpty) ...[
              Text(
                'Đã chọn:',
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: ProfileDialogTheme.textGray),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: _selectedLangs.map((lang) {
                  return Chip(
                    label: Text(lang),
                    backgroundColor: ProfileDialogTheme.orange.withValues(alpha: 0.15),
                    labelStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ProfileDialogTheme.orange,
                    ),
                    side: const BorderSide(color: ProfileDialogTheme.orange),
                    deleteIcon: const Icon(Icons.close, size: 14, color: ProfileDialogTheme.orange),
                    onDeleted: () {
                      setState(() {
                        _selectedLangs.remove(lang);
                      });
                    },
                  );
                }).toList(),
              ),
              const Divider(height: 24, color: ProfileDialogTheme.border),
            ],
            Text(
              'Gợi ý ngôn ngữ:',
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: ProfileDialogTheme.textGray),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 180),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: _presets.map((lang) {
                    final isSelected = _selectedLangs.contains(lang);
                    return ChoiceChip(
                      label: Text(lang),
                      selected: isSelected,
                      selectedColor: ProfileDialogTheme.navy,
                      backgroundColor: Colors.grey[100],
                      labelStyle: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : ProfileDialogTheme.textDark,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            if (!_selectedLangs.contains(lang)) {
                              _selectedLangs.add(lang);
                            }
                          } else {
                            _selectedLangs.remove(lang);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, _selectedLangs);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ProfileDialogTheme.navy,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('SAVE'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ProfileDialogTheme.navy,
                      side: const BorderSide(color: ProfileDialogTheme.navy),
                      minimumSize: const Size(double.infinity, 46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// 6. Appreciation Dialog
// ──────────────────────────────────────────────────────────
class AppreciationDialog extends StatefulWidget {
  final int? itemId;
  final String title;
  final String award;
  final String year;

  const AppreciationDialog({
    super.key,
    this.itemId,
    this.title = '',
    this.award = '',
    this.year = '',
  });

  @override
  State<AppreciationDialog> createState() => _AppreciationDialogState();
}

class _AppreciationDialogState extends State<AppreciationDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _awardCtrl;
  late final TextEditingController _yearCtrl;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.title);
    _awardCtrl = TextEditingController(text: widget.award);
    _yearCtrl = TextEditingController(text: widget.year);
  }

  @override
  Widget build(BuildContext context) {
    final pageTitle = widget.itemId == null ? 'Thêm giải thưởng' : 'Sửa giải thưởng';

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            pageTitle,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.bold,
              color: ProfileDialogTheme.navy,
              fontSize: 18,
            ),
          ),
          if (widget.itemId != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () {
                Navigator.pop(context, {'action': 'delete'});
              },
            ),
        ],
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Tên giải thưởng / Sự kiện'),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _awardCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Hạng mục giải thưởng'),
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _yearCtrl,
                decoration: ProfileDialogTheme.inputDecoration(labelText: 'Năm nhận'),
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.isEmpty ? 'Không được bỏ trống' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: ProfileDialogTheme.navy,
            side: const BorderSide(color: ProfileDialogTheme.navy),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text('HỦY'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'action': 'save',
                'title': _titleCtrl.text,
                'award': _awardCtrl.text,
                'year': _yearCtrl.text,
              });
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ProfileDialogTheme.navy,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            minimumSize: const Size(80, 44),
          ),
          child: const Text('LƯU'),
        ),
      ],
    );
  }
}
