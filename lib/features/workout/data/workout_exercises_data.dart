class WorkoutExercisesData {
  // Dummy YouTube video IDs - replace with actual video IDs later
  static const Map<String, List<String>> videoIds = {
    'Belly Fit': [
      '_M2Etme-tfE', // Dummy - replace with actual crunches video
      '-nJkAJpQemI', // Dummy - replace with actual bicycle crunches video
      'TvxNkmjdhMM', // Dummy - replace with actual planks video
      'Cwuxy8eo7iw', // Dummy - replace with actual leg raises video
    ],
    'leg & lower body': [
      'GPgVQaUhETE', // Dummy - replace with actual squats video
      '7SMzPn4LGjQ', // Dummy - replace with actual lunges video
      'Xp33YgPZgns', // Dummy - replace with actual glute bridges video
      'nanlMNE_3xo', // Dummy - replace with actual calf raises video
    ],
    'Arms & Upper body': [
      '5eSM88TFzAs', // Dummy - replace with actual push-ups video
      'dl8_opV0A0Y', // Dummy - replace with actual tricep dips video
      'UVMEnIaY8aU', // Dummy - replace with actual arm circles video
      'cBSD6mQIPQk', // Dummy - replace with actual bicep curls video
    ],
    'Chest & Back': [
      '5eSM88TFzAs', // Dummy - replace with actual push-ups video
      'J9zXkxUAfUA', // Dummy - replace with actual superman pose video
      '0qLP2RNKX4A', // Dummy - replace with actual reverse snow angels video
      'EOf3cGIQpA4', // Dummy - replace with actual wall push-ups video
    ],
    'Neck & Chin': [
      '7rnlAVhAK-8', // Dummy - replace with actual chin tucks video
      'UbHEH6t_OJQ', // Dummy - replace with actual neck rotations video
      'yFLp1jjvOT4', // Dummy - replace with actual jaw release video
      'XpuuUb_nnIc', // Dummy - replace with actual tongue-to-roof video
    ],
    'cardio/Full body': [
      'XR0xeuK5zBU', // Dummy - replace with actual jumping jacks video
      '5zrN7c6BVw8', // Dummy - replace with actual burpees video
      'QPfOZ0e30xg', // Dummy - replace with actual high knees video
      '5gtLC5BgN7Q', // Dummy - replace with actual skater jumps video
    ],
  };

  static List<Map<String, dynamic>> getExercisesForWorkout(String workoutName) {
    switch (workoutName) {
      case 'Belly Fit':
        return [
          {
            'name': 'Crunches',
            'description': 'Basic abdominal exercise targeting the upper abs',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['Belly Fit']![0],
          },
          {
            'name': 'Bicycle Crunches',
            'description': 'Rotating crunch movement for core strength',
            'duration': '3 sets x 20 reps',
            'videoId': videoIds['Belly Fit']![1],
          },
          {
            'name': 'Planks (Front & Side)',
            'description': 'Isometric core exercise for stability',
            'duration': '3 sets x 30-60 sec',
            'videoId': videoIds['Belly Fit']![2],
          },
          {
            'name': 'Leg Raises & Flutter Kicks',
            'description': 'Lower ab and hip flexor strengthening',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['Belly Fit']![3],
          },
        ];

      case 'leg & lower body':
        return [
          {
            'name': 'Squats',
            'description': 'Regular, jump, and sumo squats for leg strength',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['leg & lower body']![0],
          },
          {
            'name': 'Lunges',
            'description': 'Forward, reverse, and side lunges',
            'duration': '3 sets x 12 each leg',
            'videoId': videoIds['leg & lower body']![1],
          },
          {
            'name': 'Glute Bridges / Hip Thrusts',
            'description': 'Target glutes and hamstrings',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['leg & lower body']![2],
          },
          {
            'name': 'Calf Raises',
            'description': 'Strengthen calf muscles',
            'duration': '3 sets x 20 reps',
            'videoId': videoIds['leg & lower body']![3],
          },
        ];

      case 'Arms & Upper body':
        return [
          {
            'name': 'Push-ups',
            'description': 'Standard, diamond, and wide push-ups',
            'duration': '3 sets x 10-15 reps',
            'videoId': videoIds['Arms & Upper body']![0],
          },
          {
            'name': 'Tricep Dips',
            'description': 'Using a chair for tricep strength',
            'duration': '3 sets x 12 reps',
            'videoId': videoIds['Arms & Upper body']![1],
          },
          {
            'name': 'Arm Circles',
            'description': 'Warm-up and shoulder mobility',
            'duration': '2 sets x 30 sec',
            'videoId': videoIds['Arms & Upper body']![2],
          },
          {
            'name': 'Bicep Curls',
            'description': 'Using bottles or resistance bands',
            'duration': '3 sets x 12 reps',
            'videoId': videoIds['Arms & Upper body']![3],
          },
        ];

      case 'Chest & Back':
        return [
          {
            'name': 'Push-ups (Incline/Decline)',
            'description': 'Chest-focused push-up variations',
            'duration': '3 sets x 10-15 reps',
            'videoId': videoIds['Chest & Back']![0],
          },
          {
            'name': 'Superman Pose',
            'description': 'Lower back strengthening exercise',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['Chest & Back']![1],
          },
          {
            'name': 'Reverse Snow Angels',
            'description': 'Upper back and shoulder mobility',
            'duration': '3 sets x 12 reps',
            'videoId': videoIds['Chest & Back']![2],
          },
          {
            'name': 'Wall Push-ups',
            'description': 'Beginner-friendly chest exercise',
            'duration': '3 sets x 15 reps',
            'videoId': videoIds['Chest & Back']![3],
          },
        ];

      case 'Neck & Chin':
        return [
          {
            'name': 'Chin Tucks',
            'description': 'Neck posture and strength exercise',
            'duration': '3 sets x 10 reps',
            'videoId': videoIds['Neck & Chin']![0],
          },
          {
            'name': 'Neck Rotations',
            'description': 'Gentle neck mobility and flexibility',
            'duration': '2 sets x 10 each direction',
            'videoId': videoIds['Neck & Chin']![1],
          },
          {
            'name': 'Jaw Release Exercises',
            'description': 'Relieve jaw tension and improve mobility',
            'duration': '2 sets x 10 reps',
            'videoId': videoIds['Neck & Chin']![2],
          },
          {
            'name': 'Tongue-to-Roof Holds',
            'description': 'Facial and neck muscle toning',
            'duration': '3 sets x 30 sec',
            'videoId': videoIds['Neck & Chin']![3],
          },
        ];

      case 'cardio/Full body':
        return [
          {
            'name': 'Jumping Jacks',
            'description': 'Full-body cardio warm-up',
            'duration': '3 sets x 30 sec',
            'videoId': videoIds['cardio/Full body']![0],
          },
          {
            'name': 'Burpees',
            'description': 'High-intensity full-body exercise',
            'duration': '3 sets x 10 reps',
            'videoId': videoIds['cardio/Full body']![1],
          },
          {
            'name': 'High Knees',
            'description': 'Cardio and leg strength exercise',
            'duration': '3 sets x 30 sec',
            'videoId': videoIds['cardio/Full body']![2],
          },
          {
            'name': 'Skater Jumps',
            'description': 'Lateral movement and balance',
            'duration': '3 sets x 12 each side',
            'videoId': videoIds['cardio/Full body']![3],
          },
        ];

      default:
        return [];
    }
  }

  // Helper method to get video URL from video ID
  static String getVideoUrl(String videoId) {
    return 'https://www.youtube.com/watch?v=$videoId';
  }
}

