# Changelog

## 3.2.0

- Added `mode` to a message's or broadcast's `template`, taking a `Helo::TemplateMode`: `LIQUID`
  (the default) renders full Liquid, `SIMPLE` only replaces `{{ key }}` with values from `data`, and
  `NONE` sends the content as written.

## 3.1.0

- Added `unsubscribeMode` to channels.

## 3.0.0

- **Breaking**: Activity list endpoints now take a `cursor` pagination parameter (replaces `after` parameter, which deprecated).
- Added `eventId` to activity events response (a stable, unique identifier for each event).

## 2.1.1

- Path parameters are now URL-encoded. An ID containing characters such as `/`, `?` or `{` is sent as
  that ID, where it used to raise `URI::InvalidURIError` or change the request's path and query.

## 2.1.0

- Added `validation` parameter to batch sending requests, allowing control over the processing behaviour of partial failures.

## 2.0.0

- Automatic retries now go through the `faraday-retry` middleware, a new dependency. The policy is
  unchanged apart from the backoff, which waits at least the base delay rather than a random part of it.
- **Breaking:** `config.max_retries` is replaced by `config.retry_options`, a hash merged over the
  options the SDK gives `faraday-retry`. Use `config.retry_options = { max: 0 }` to disable retries;
  `interval:` changes the wait and `retry_block:` hooks into each retry.

## 1.4.0

- Added automatic retries. A request that fails with a network error, a timeout, or a
  `408`, `429` or `5xx` response is retried up to 2 times with backoff, but only when sending it
  again can't do anything twice. Set `config.max_retries` to change how many, or `0` to disable
  them.
- `send_transactional`, `send_transactional_batch`, `send_broadcast` and
  `send_broadcast_message` now generate an idempotency key when you don't pass
  `idempotency_key`, and send the same key on every retry, so a send whose response was lost is
  never sent twice.

## 1.3.0

- Added `Helo::ConnectionError`, raised when the API can't be reached (the
  connection failed or timed out). It's a subclass of `Helo::APIError`, so
  existing `rescue Helo::APIError` still catches it.
- Improved the documentation of the template methods, including MJML support.

## 1.2.0

- Added sending template management
- Added support for custom tracking domains

## 1.1.0

- Added `Helo::Mailer`, an ActionMailer delivery method registered as `:helo` in Rails apps.
- Added `id` to the `template` of `send_transactional` and `send_broadcast`, to send a stored template
  instead of an inline `subject`, `html` and `text`.

## 1.0.1

- Release pipeline updates

## 1.0.0

- Initial release
