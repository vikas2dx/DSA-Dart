class ArrayPrograms {
  //two pointers
  bool isMirrorArray(List<int> nums) {
    int left = 0;
    int right = nums.length - 1;

    while (left < right) {
      if (nums[left] != nums[right]) return false;
      left++;
      right--;
    }

    return true;
  }

  //Traversal
  int? secondLargest(List<int> nums) {
    if (nums.length < 2) return null;

    int? largest;
    int? secondLargest;

    for (int num in nums) {
      if (largest == null || num > largest) {
        secondLargest = largest;
        largest = num;
      } else if ((secondLargest == null || num > secondLargest) &&
          num != largest) {
        secondLargest = num;
      }
    }
    return secondLargest;
  }

  //PrefixSum : Range Sum Query
  int rangeSumQuery(List<int> nums, int left, int right) {
    if (nums.isEmpty) {
      throw ArgumentError("Invalid Argument");
    }

    if (left < 0 || right >= nums.length || left > right) {
      throw RangeError("Invalid Range");
    }

    var prefixSum = List<int>.filled(nums.length + 1, 0);

    for (int i = 0; i < nums.length; i++) {
      prefixSum[i + 1] = prefixSum[i] + nums[i];
    }

    return prefixSum[right + 1] - prefixSum[left];
  }

  // Two Pointer: Remove Duplicates from Sorted Array
  void removeDuplicateValues(List<int> nums) {
    if (nums.isEmpty) return;
    int slow = 0;

    for (int fast = 1; fast < nums.length; fast++) {
      if (nums[fast] != nums[slow]) {
        slow++;
        nums[slow] = nums[fast];
      }
    }

    for (int i = 0; i <= slow; i++) {
      print(nums[i]);
    }
  }

  // Sliding Window: Find Maximum Sum Subarray of Size K
  int maxSumSubarray(List<int> nums, int k) {
    if (nums.isEmpty || k <= 0 || k > nums.length) {
      throw ArgumentError('Invalid input: k must be between 1 and nums.length');
    }
    int windowSum = 0;
    for (int i = 0; i < k; i++) {
      windowSum = windowSum + nums[i];
    }
    var maxSum = windowSum;
    for (int i = k; i < nums.length; i++) {
      windowSum = windowSum + nums[i] - nums[i - k];

      if (windowSum > maxSum) {
        maxSum = windowSum;
      }
    }

    return maxSum;
  }

  // Kadane's Algorithm: Find Maximum Subarray Sum
  int maxSubarraySum(List<int> nums) {
    if (nums.isEmpty) {
      throw ArgumentError("Invalid Errors");
    }

    int maxSum = nums[0];
    int currentSum = nums[0];

    for (int i = 1; i < nums.length; i++) {
      if (currentSum + nums[i] > nums[i]) {
        currentSum = currentSum + nums[i];
      } else {
        currentSum = nums[i];
      }

      if (currentSum > maxSum) {
        maxSum = currentSum;
      }
    }
    return maxSum;
  }

  //Hashing: Two Sum
  List<int> twoSum(List<int> nums, int target) {
    if (nums.length < 2) {
      throw ArgumentError("Invalid Input");
    }

    final map = <int, int>{};

    for (int i = 0; i < nums.length; i++) {
      int complement = target - nums[i];
      if (map.containsKey(complement)) {
        return [map[complement]!, i];
      }

      map[nums[i]] = i;
    }
    throw ArgumentError('No two sum solution');
  }
}
