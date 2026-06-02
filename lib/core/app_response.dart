class ApiResponse<T> {
  Status status;
  T? data;
  final String? message;

  ApiResponse.initial(this.message) : status = Status.INITIAL;
  ApiResponse.loading(this.message) : status = Status.LOADING;
  ApiResponse.completed(this.data) : status = Status.COMPLETED, message = null;
  ApiResponse.error(this.message) : status = Status.ERROR, data = null;
}

enum Status { INITIAL, LOADING, COMPLETED, ERROR }
