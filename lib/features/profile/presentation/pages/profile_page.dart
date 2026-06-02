import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../../data/models/profile_model.dart';
import '../widgets/edit_profile_dialogs.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isCenteredHeader = true; // Bắt đầu ở kiểu hiển thị Profile sinh viên (Ảnh tròn căn giữa - Hình 3 & 5)
  final Map<String, bool> _isExpanded = {
    'about_me': false,
    'work_experience': false,
    'education': false,
    'skill': false,
    'language': false,
    'appreciation': false,
    'resume': false,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state is ProfileInitial) {
          context.read<ProfileBloc>().add(LoadProfile());
          return const Scaffold(
            backgroundColor: ProfileDialogTheme.background,
            body: Center(child: CircularProgressIndicator(color: ProfileDialogTheme.navy)),
          );
        } else if (state is ProfileLoading) {
          return const Scaffold(
            backgroundColor: ProfileDialogTheme.background,
            body: Center(child: CircularProgressIndicator(color: ProfileDialogTheme.navy)),
          );
        } else if (state is ProfileLoaded) {
          return Scaffold(
            backgroundColor: ProfileDialogTheme.background,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  // 1. Premium Wavy Header Banner (Toggleable)
                  _isCenteredHeader
                      ? _buildCenteredHeader(context, state.profileInfo)
                      : _buildLeftHeader(context, state.profileInfo),

                  // 2. Profile Details Cards List
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        // About Me Card
                        _buildAboutMeCard(context, state.profileInfo),
                        const SizedBox(height: 12),

                        // Work Experience Card
                        _buildWorkExperienceCard(context, state.workExperiences),
                        const SizedBox(height: 12),

                        // Education Card
                        _buildEducationCard(context, state.educations),
                        const SizedBox(height: 12),

                        // Skills Card
                        _buildSkillsCard(context, state.skills),
                        const SizedBox(height: 12),

                        // Languages Card
                        _buildLanguagesCard(context, state.languages),
                        const SizedBox(height: 12),

                        // Appreciation Card
                        _buildAppreciationCard(context, state.appreciations),
                        const SizedBox(height: 12),

                        // Static / Mock Resume Card for Visual Completeness
                        _buildResumeCard(context),
                        const SizedBox(height: 24),

                        // Bottom "UPDATE" button matching mockup Screen 3 & 5
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Thông tin hồ sơ đã được cập nhật thành công!'),
                                  backgroundColor: ProfileDialogTheme.navy,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ProfileDialogTheme.navy,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'UPDATE',
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        } else if (state is ProfileError) {
          return Scaffold(
            backgroundColor: ProfileDialogTheme.background,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<ProfileBloc>().add(LoadProfile()),
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  // ──────────────────────────────────────────────────────────
  // Expandable Wrapper UI Helper
  // ──────────────────────────────────────────────────────────
  Widget _buildSectionCard({
    required String key,
    required String title,
    required IconData icon,
    required Widget actionWidget,
    required Widget expandedContent,
  }) {
    final isExpanded = _isExpanded[key] ?? false;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ProfileDialogTheme.itemColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: AnimatedCrossFade(
        firstChild: InkWell(
          onTap: () {
            setState(() {
              _isExpanded[key] = true;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, color: ProfileDialogTheme.navy, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      title,
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: ProfileDialogTheme.textDark,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF0E6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: ProfileDialogTheme.orange,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
        secondChild: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Expanded Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isExpanded[key] = false;
                      });
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      children: [
                        Icon(icon, color: ProfileDialogTheme.navy, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          title,
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: ProfileDialogTheme.textDark,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.keyboard_arrow_up, color: Colors.grey, size: 16),
                      ],
                    ),
                  ),
                  actionWidget,
                ],
              ),
              const SizedBox(height: 12),
              expandedContent,
            ],
          ),
        ),
        crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        duration: const Duration(milliseconds: 200),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 1. Centered Header Layout (Screen 3 & 5)
  // ──────────────────────────────────────────────────────────
  Widget _buildCenteredHeader(BuildContext context, ProfileInfoModel info) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background banner with gradient & curved bottom
        Container(
          height: 170,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E2468), Color(0xFF130160)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Quay lại trang trước')),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0),
                    child: Text(
                      'Profile',
                      style: GoogleFonts.montserrat(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.swap_horiz, color: Colors.white),
                    tooltip: 'Đổi kiểu Header (Căn trái / Căn giữa)',
                    onPressed: () {
                      setState(() {
                        _isCenteredHeader = !_isCenteredHeader;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),

        // White card wrapper centered
        Padding(
          padding: const EdgeInsets.only(top: 110, left: 16, right: 16),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: ProfileDialogTheme.itemColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: ProfileDialogTheme.orange, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: NetworkImage(info.avatarUrl),
                    onBackgroundImageError: (_, __) {},
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  info.name,
                  style: GoogleFonts.montserrat(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ProfileDialogTheme.textDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  info.email,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ProfileDialogTheme.textGray,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────
  // 2. Left-Aligned Header Layout with Stats (Screen 1 & 2)
  // ──────────────────────────────────────────────────────────
  Widget _buildLeftHeader(BuildContext context, ProfileInfoModel info) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background banner with gradient & curved bottom
        Container(
          height: 190,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E2468), Color(0xFF130160)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Profile',
                        style: GoogleFonts.montserrat(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.swap_horiz, color: Colors.white),
                            tooltip: 'Đổi kiểu Header (Căn trái / Căn giữa)',
                            onPressed: () {
                              setState(() {
                                _isCenteredHeader = !_isCenteredHeader;
                              });
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.share_outlined, color: Colors.white),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings_outlined, color: Colors.white),
                            onPressed: () {},
                          ),
                        ],
                      )
                    ],
                  ),
                  const Spacer(),
                  Opacity(
                    opacity: 0.1,
                    child: Container(
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(100),
                          bottomRight: Radius.circular(100),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // White card wrapper with avatar overlapping the banner
        Padding(
          padding: const EdgeInsets.only(top: 140, left: 16, right: 16),
          child: Container(
            decoration: BoxDecoration(
              color: ProfileDialogTheme.itemColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Circular Avatar with golden border
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ProfileDialogTheme.orange, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: NetworkImage(info.avatarUrl),
                        onBackgroundImageError: (_, __) {},
                      ),
                    ),
                    const SizedBox(width: 14),
                    // Name, Email, Location
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            info.name,
                            style: GoogleFonts.montserrat(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: ProfileDialogTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            info.email,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: ProfileDialogTheme.textGray,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 14, color: ProfileDialogTheme.textGray),
                              const SizedBox(width: 4),
                              Text(
                                info.location,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: ProfileDialogTheme.textGray,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Edit Profile Info Button
                    IconButton(
                      icon: const Icon(Icons.edit_note, color: ProfileDialogTheme.orange, size: 28),
                      onPressed: () async {
                        final result = await showDialog<ProfileInfoModel>(
                          context: context,
                          builder: (_) => EditInfoDialog(currentInfo: info),
                        );
                        if (result != null && context.mounted) {
                          context.read<ProfileBloc>().add(UpdateProfileInfoEvent(result));
                        }
                      },
                    ),
                  ],
                ),
                const Divider(height: 24, color: ProfileDialogTheme.border),
                // Followers stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem('${info.followers} Follower'),
                    Container(height: 16, width: 1, color: ProfileDialogTheme.border),
                    _buildStatItem('${info.following} Following'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String label) {
    final parts = label.split(' ');
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '${parts[0]} ',
            style: GoogleFonts.montserrat(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: ProfileDialogTheme.textDark,
            ),
          ),
          TextSpan(
            text: parts.skip(1).join(' '),
            style: GoogleFonts.inter(
              fontSize: 12,
              color: ProfileDialogTheme.textGray,
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 1. About Me Card
  // ──────────────────────────────────────────────────────────
  Widget _buildAboutMeCard(BuildContext context, ProfileInfoModel info) {
    return _buildSectionCard(
      key: 'about_me',
      title: 'About me',
      icon: Icons.person_outline_rounded,
      actionWidget: IconButton(
        icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<String>(
            context: context,
            builder: (_) => AboutMeDialog(currentText: info.aboutMe),
          );
          if (result != null && context.mounted) {
            context.read<ProfileBloc>().add(
                  UpdateProfileInfoEvent(info.copyWith(aboutMe: result)),
                );
          }
        },
      ),
      expandedContent: Text(
        info.aboutMe.isNotEmpty ? info.aboutMe : 'Chưa có thông tin giới thiệu.',
        style: GoogleFonts.inter(
          fontSize: 12,
          color: ProfileDialogTheme.textGray,
          height: 1.5,
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 2. Work Experience Card (CRUD)
  // ──────────────────────────────────────────────────────────
  Widget _buildWorkExperienceCard(BuildContext context, List<WorkExperienceModel> exps) {
    return _buildSectionCard(
      key: 'work_experience',
      title: 'Work experience',
      icon: Icons.work_outline_rounded,
      actionWidget: IconButton(
        icon: const Icon(Icons.add, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (_) => const WorkEducationDialog(isEducation: false),
          );
          if (result != null && result['action'] == 'save' && context.mounted) {
            final exp = WorkExperienceModel(
              title: result['title'],
              company: result['sub'],
              duration: result['duration'],
            );
            context.read<ProfileBloc>().add(AddWorkExperienceEvent(exp));
          }
        },
      ),
      expandedContent: exps.isEmpty
          ? Text(
              'Chưa có thông tin kinh nghiệm làm việc.',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: exps.length,
              separatorBuilder: (_, __) => const Divider(height: 20, color: ProfileDialogTheme.border),
              itemBuilder: (context, index) {
                final exp = exps[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            exp.title,
                            style: GoogleFonts.montserrat(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: ProfileDialogTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            exp.company,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: ProfileDialogTheme.textDark.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            exp.duration,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: ProfileDialogTheme.textGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 18),
                      onPressed: () async {
                        final result = await showDialog<Map<String, dynamic>>(
                          context: context,
                          builder: (_) => WorkEducationDialog(
                            isEducation: false,
                            itemId: exp.id,
                            title: exp.title,
                            sub: exp.company,
                            duration: exp.duration,
                          ),
                        );
                        if (result != null && context.mounted) {
                          if (result['action'] == 'save') {
                            final updated = WorkExperienceModel(
                              id: exp.id,
                              title: result['title'],
                              company: result['sub'],
                              duration: result['duration'],
                            );
                            context.read<ProfileBloc>().add(UpdateWorkExperienceEvent(updated));
                          } else if (result['action'] == 'delete') {
                            context.read<ProfileBloc>().add(DeleteWorkExperienceEvent(exp.id!));
                          }
                        }
                      },
                    ),
                  ],
                );
              },
            ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 3. Education Card (CRUD)
  // ──────────────────────────────────────────────────────────
  Widget _buildEducationCard(BuildContext context, List<EducationModel> edus) {
    return _buildSectionCard(
      key: 'education',
      title: 'Education',
      icon: Icons.school_outlined,
      actionWidget: IconButton(
        icon: const Icon(Icons.add, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (_) => const WorkEducationDialog(isEducation: true),
          );
          if (result != null && result['action'] == 'save' && context.mounted) {
            final edu = EducationModel(
              major: result['title'],
              institution: result['sub'],
              duration: result['duration'],
            );
            context.read<ProfileBloc>().add(AddEducationEvent(edu));
          }
        },
      ),
      expandedContent: edus.isEmpty
          ? Text(
              'Chưa có thông tin học vấn.',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: edus.length,
              separatorBuilder: (_, __) => const Divider(height: 20, color: ProfileDialogTheme.border),
              itemBuilder: (context, index) {
                final edu = edus[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            edu.major,
                            style: GoogleFonts.montserrat(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: ProfileDialogTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            edu.institution,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: ProfileDialogTheme.textDark.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            edu.duration,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: ProfileDialogTheme.textGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 18),
                      onPressed: () async {
                        final result = await showDialog<Map<String, dynamic>>(
                          context: context,
                          builder: (_) => WorkEducationDialog(
                            isEducation: true,
                            itemId: edu.id,
                            title: edu.major,
                            sub: edu.institution,
                            duration: edu.duration,
                          ),
                        );
                        if (result != null && context.mounted) {
                          if (result['action'] == 'save') {
                            final updated = EducationModel(
                              id: edu.id,
                              major: result['title'],
                              institution: result['sub'],
                              duration: result['duration'],
                            );
                            context.read<ProfileBloc>().add(UpdateEducationEvent(updated));
                          } else if (result['action'] == 'delete') {
                            context.read<ProfileBloc>().add(DeleteEducationEvent(edu.id!));
                          }
                        }
                      },
                    ),
                  ],
                );
              },
            ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 4. Skills Card (Wrap Chips)
  // ──────────────────────────────────────────────────────────
  Widget _buildSkillsCard(BuildContext context, List<SkillModel> skills) {
    final skillNames = skills.map((s) => s.name).toList();
    return _buildSectionCard(
      key: 'skill',
      title: 'Skill',
      icon: Icons.verified_outlined,
      actionWidget: IconButton(
        icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<List<String>>(
            context: context,
            builder: (_) => SkillsDialog(currentSkills: skillNames),
          );
          if (result != null && context.mounted) {
            context.read<ProfileBloc>().add(UpdateSkillsEvent(result));
          }
        },
      ),
      expandedContent: skills.isEmpty
          ? Text(
              'Chưa có kỹ năng.',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            )
          : Wrap(
              spacing: 8,
              runSpacing: 6,
              children: skills.map((skill) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    skill.name,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ProfileDialogTheme.textDark,
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 5. Languages Card (Wrap Chips)
  // ──────────────────────────────────────────────────────────
  Widget _buildLanguagesCard(BuildContext context, List<LanguageModel> langs) {
    final langNames = langs.map((l) => l.name).toList();
    return _buildSectionCard(
      key: 'language',
      title: 'Language',
      icon: Icons.language,
      actionWidget: IconButton(
        icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<List<String>>(
            context: context,
            builder: (_) => LanguagesDialog(currentLangs: langNames),
          );
          if (result != null && context.mounted) {
            context.read<ProfileBloc>().add(UpdateLanguagesEvent(result));
          }
        },
      ),
      expandedContent: langs.isEmpty
          ? Text(
              'Chưa có ngôn ngữ.',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            )
          : Wrap(
              spacing: 8,
              runSpacing: 6,
              children: langs.map((lang) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    lang.name,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ProfileDialogTheme.textDark,
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 6. Appreciation Card (CRUD)
  // ──────────────────────────────────────────────────────────
  Widget _buildAppreciationCard(BuildContext context, List<AppreciationModel> apps) {
    return _buildSectionCard(
      key: 'appreciation',
      title: 'Appreciation',
      icon: Icons.emoji_events_outlined,
      actionWidget: IconButton(
        icon: const Icon(Icons.add, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () async {
          final result = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (_) => const AppreciationDialog(),
          );
          if (result != null && result['action'] == 'save' && context.mounted) {
            final app = AppreciationModel(
              title: result['title'],
              award: result['award'],
              year: result['year'],
            );
            context.read<ProfileBloc>().add(AddAppreciationEvent(app));
          }
        },
      ),
      expandedContent: apps.isEmpty
          ? Text(
              'Chưa có thông tin giải thưởng.',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: apps.length,
              separatorBuilder: (_, __) => const Divider(height: 20, color: ProfileDialogTheme.border),
              itemBuilder: (context, index) {
                final app = apps[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            app.title,
                            style: GoogleFonts.montserrat(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: ProfileDialogTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            app.award,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: ProfileDialogTheme.textDark.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            app.year,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: ProfileDialogTheme.textGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: ProfileDialogTheme.orange, size: 18),
                      onPressed: () async {
                        final result = await showDialog<Map<String, dynamic>>(
                          context: context,
                          builder: (_) => AppreciationDialog(
                            itemId: app.id,
                            title: app.title,
                            award: app.award,
                            year: app.year,
                          ),
                        );
                        if (result != null && context.mounted) {
                          if (result['action'] == 'save') {
                            final updated = AppreciationModel(
                              id: app.id,
                              title: result['title'],
                              award: result['award'],
                              year: result['year'],
                            );
                            context.read<ProfileBloc>().add(UpdateAppreciationEvent(updated));
                          } else if (result['action'] == 'delete') {
                            context.read<ProfileBloc>().add(DeleteAppreciationEvent(app.id!));
                          }
                        }
                      },
                    ),
                  ],
                );
              },
            ),
    );
  }

  // ──────────────────────────────────────────────────────────
  // 7. Resume / Documents Card (Mocked for Visual Completeness)
  // ──────────────────────────────────────────────────────────
  Widget _buildResumeCard(BuildContext context) {
    return _buildSectionCard(
      key: 'resume',
      title: 'Resume',
      icon: Icons.description_outlined,
      actionWidget: IconButton(
        icon: const Icon(Icons.add, color: ProfileDialogTheme.orange, size: 20),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tính năng tải lên Resume đang được phát triển!')),
          );
        },
      ),
      expandedContent: Container(
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: ProfileDialogTheme.border),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.picture_as_pdf, color: Colors.red, size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nguyen_Van_A_CV.pdf',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: ProfileDialogTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '867 Kb • 14 Feb 2026',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: ProfileDialogTheme.textGray,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
