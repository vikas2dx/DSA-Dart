class SearchAndSort
{
// Linear Search: Find an Element in an Unsorted Array (returns index, or -1 if not found)
  int linearSearch(List<int> nums, int target) {
    for (int i = 0; i < nums.length; i++) {
      if (nums[i] == target) {
        return i;
      }
    }

    return -1;
  }

// Linear Search: Find an Element in a Sorted Array (returns index, or -1 if not found)
  int linearSearchSorted(List<int> nums, int target) {
    for (int i = 0; i < nums.length; i++) {
      if (nums[i] == target) {
        return i;
      }
      // Early exit optimization: since the array is sorted in ascending order,
      // no subsequent element can equal target once nums[i] > target
      if (nums[i] > target) {
        return -1;
      }
    }

    return -1;
  }

// Binary Search: Find an Element in a Sorted Array (returns index, or -1 if not found)
  int binarySearch(List<int> nums, int target) {
    int left = 0;
    int right = nums.length - 1;

    while (left <= right) {
      final mid = left + (right - left) ~/ 2;

      if (nums[mid] == target) {
        return mid;
      } else if (nums[mid] < target) {
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }

    return -1;
  }

// Bubble Sort: In-place ascending sort with early-exit optimization
  void bubbleSort(List<int> nums) {
    final n = nums.length;

    for (int i = 0; i < n - 1; i++) {
      bool swapped = false;

      for (int j = 0; j < n - 1 - i; j++) {
        if (nums[j] > nums[j + 1]) {
          final temp = nums[j];
          nums[j] = nums[j + 1];
          nums[j + 1] = temp;
          swapped = true;
        }
      }

      if (!swapped) break;
    }
  }
}