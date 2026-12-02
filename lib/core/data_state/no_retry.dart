// Riverpod 3 retries failed providers by default. Our error views already
// offer a retry, so automatic retries only delay showing the error.
Duration? noRetry(int retryCount, Object error) => null;
