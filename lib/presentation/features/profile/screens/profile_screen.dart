import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:prac9/presentation/features/auth/cubit/auth_cubit.dart';
import 'package:prac9/presentation/features/profile/cubit/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProfileCubit()),
      ],
      child: const _ProfileScreenContent(),
    );
  }
}

class _ProfileScreenContent extends StatelessWidget {
  const _ProfileScreenContent();

  void _logout(BuildContext context) {
    context.read<AuthCubit>().logout();
    context.go('/auth');
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Профиль'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
          ),
          body: state is ProfileLoaded
              ? _buildProfileContent(context, state, cubit)
              : const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildProfileContent(
      BuildContext context,
      ProfileLoaded state,
      ProfileCubit cubit,
      ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue[100],
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.blue[600],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  state.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  state.email,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Личная информация
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Личная информация',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: state.name,
                    decoration: const InputDecoration(
                      labelText: 'Имя',
                      prefixIcon: Icon(Icons.person),
                    ),
                    onChanged: (value) => cubit.updateName(value),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: state.email,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    onChanged: (value) => cubit.updateEmail(value),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: state.weight.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Вес (кг)',
                      prefixIcon: Icon(Icons.monitor_weight),
                      suffixText: 'кг',
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      final weight = int.tryParse(value);
                      if (weight != null) cubit.updateWeight(weight);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: state.height.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Рост (см)',
                      prefixIcon: Icon(Icons.height),
                      suffixText: 'см',
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      final height = int.tryParse(value);
                      if (height != null) cubit.updateHeight(height);
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Кнопки действий
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Выйти из аккаунта'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

