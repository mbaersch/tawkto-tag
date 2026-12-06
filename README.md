# tawk.to (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for the [tawk.to](https://www.tawk.to/) live chat widget.
It replaces the Custom HTML snippets from the tawk.to help center:

- **Initialization** – loads the widget with an optional consent check, visitor data and widget settings
- **Events to dataLayer** – one dataLayer event per widget hook (chat started, offline form submitted,
  rating …) without personal data
- **Actions** – login/logout, switch widget, attributes, tags, custom events and widget commands via the
  [tawk.to JavaScript API](https://developer.tawk.to/jsapi/)

This template is not affiliated with or supported by tawk.to.

![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-submitted-orange) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/tawkto-tag) ![License](https://img.shields.io/github/license/mbaersch/tawkto-tag)

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize tawk.to*, enter property ID and widget ID from your widget
   code (`https://embed.tawk.to/PROPERTY-ID/WIDGET-ID`) and fire it on *Initialization – All Pages*
   (or *All Pages*). Remove any Custom HTML tag that loads tawk.to.
3. Create **action tags** as needed, e.g. setting attributes on a login event or maximizing the chat on a
   button click.

Init and actions can be combined in one tag. Firing an init tag again is safe: settings and hooks are
applied and the widget is loaded only once per page.

## Initialization

| Field | tawk.to API |
|---|---|
| Property ID, widget ID | `https://embed.tawk.to/<property>/<widget>` |
| Do not start automatically | `Tawk_API.autoStart = false` – start later with the action *Start widget* |
| z-index | `Tawk_API.customStyle = {zIndex}` |
| Visitor data (name, email, hash) | `Tawk_API.visitor` – set before loading, as required by tawk.to |

The official snippet also sets `Tawk_LoadStart = new Date()`. The template leaves it out on purpose: the
current widget code (loader, main bundle and its modules) does not read this variable, and sandboxed
template code cannot create `Date` objects.

### Consent

tawk.to has no consent API (only a consent form that can be enabled per widget in the dashboard). The
template therefore controls **whether the widget is loaded at all**:

| Consent check | Behavior |
|---|---|
| None | Widget is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads the selected consent type (default `analytics_storage`). If consent is granted later on the same page, a consent listener loads the widget. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

If the widget is loaded and consent is revoked, it is shut down with `Tawk_API.shutdown()` (can be switched
off). If consent is revoked while the widget is still loading, it is shut down as soon as it has loaded. If
consent is granted again on the same page, it restarts with `Tawk_API.start()` unless auto-start is
disabled.

## Events to dataLayer

Each selected hook pushes `{event: '<prefix><name>', tawk_hook: '<hook>'}` (default prefix `tawk_`):

![tawk.to events in Tag Assistant](res/datalayer-example.png)

| Event | Hook | Additional parameter | Default |
|---|---|---|---|
| `tawk_before_load` | `onBeforeLoad` | | off |
| `tawk_load` | `onLoad` | | on |
| `tawk_status_change` | `onStatusChange` | `tawk_status`: online / away / offline | off |
| `tawk_chat_maximized` | `onChatMaximized` | | on |
| `tawk_chat_minimized` | `onChatMinimized` | | off |
| `tawk_chat_hidden` | `onChatHidden` | | off |
| `tawk_chat_started` | `onChatStarted` | | on |
| `tawk_chat_ended` | `onChatEnded` | | on |
| `tawk_agent_join_chat` | `onAgentJoinChat` | `tawk_agent_id` | off |
| `tawk_agent_leave_chat` | `onAgentLeaveChat` | `tawk_agent_id` | off |
| `tawk_chat_satisfaction` | `onChatSatisfaction` | `tawk_satisfaction`: -1 / 0 / 1 | on |
| `tawk_prechat_submit` | `onPrechatSubmit` | | on |
| `tawk_offline_submit` | `onOfflineSubmit` | | on |
| `tawk_chat_message_visitor` | `onChatMessageVisitor` | | off |
| `tawk_chat_message_agent` | `onChatMessageAgent` | | off |
| `tawk_chat_message_system` | `onChatMessageSystem` | | off |
| `tawk_unread_count_changed` | `onUnreadCountChanged` (not in the tawk.to docs, found in the widget code) | `tawk_unread_count` | off |
| `tawk_file_upload` | `onFileUpload` | | off |
| `tawk_tags_updated` | `onTagsUpdated` | `tawk_tags` | off |
| `tawk_transcript_request` | `onTranscriptRequest` | | off |
| `tawk_visitor_name_changed` | `onVisitorNameChanged` | | off |

**No personal data:** form contents, message texts, names, email addresses, file links and agent names are
never pushed to the dataLayer, only the fact that the event happened.

Each tawk.to hook holds a single function. If the page already assigned one, the template calls it after its
own handler, so existing code keeps working.

The widget reads the hooks **once when it starts**; hooks assigned later are ignored. The template sets them
before loading the widget, so events are only available if this template loads the widget. If tawk.to is
also loaded by other code (e.g. a Custom HTML tag or a CMS plugin) and that code runs first, no events reach
the dataLayer – remove the other integration.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | tawk.to API |
|---|---|---|
| 1 | Start widget | `Tawk_API.start({showWidget: true})` |
| 2 | Login / logout | `Tawk_API.login({userId, hash, name, email, phone})` / `Tawk_API.logout()` |
| 3 | Switch widget | `Tawk_API.switchWidget({propertyId, widgetId})` |
| 4 | Attributes (table) | `Tawk_API.setAttributes({...})` – max. 50 keys (letters, digits, dashes, underscores; up to 50 characters), values up to 255 characters |
| 5 | Add / remove tags (tables) | `Tawk_API.addTags([...])` / `Tawk_API.removeTags([...])` |
| 6 | Custom event | `Tawk_API.addEvent(name, metadata)` – shown in the visitor's timeline in tawk.to, see [Event names](#event-names) |
| 7 | Widget command | `maximize`, `minimize`, `toggle`, `popup`, `showWidget`, `hideWidget`, `toggleVisibility`, `endChat`, `shutdown` |

`login` and setting name or email via attributes require **secure mode**: an HMAC-SHA256 hash created on
your server with the property's API key (see the [tawk.to docs](https://developer.tawk.to/jsapi/)). The
template only passes the hash on, e.g. from a dataLayer variable your backend fills.

### Event names

tawk.to only accepts event names and metadata keys of up to 50 letters, digits or dashes. Other names are
rejected by tawk.to's server (`INVALID_EVENT_NAME`, `INVALID_ATTRIBUTES`), without any error in the tag. The
template therefore converts underscores, spaces and dots to dashes, so GA4 event names work, e.g. with
`{{Event}}`: `add_to_cart` is sent as `add-to-cart`. Names that are still invalid (e.g. with umlauts or more
than 50 characters) are skipped and make the tag report *Failed*. Attribute keys of `setAttributes` may
contain underscores and are sent unchanged.

tawk.to API methods only work after the widget has loaded. The template buffers all actions and sends them
when `onLoad` fires – no tag sequencing needed. If the widget was loaded in another way, the template
detects this via `Tawk_API.getStatus()` and calls the methods directly.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[tawk.to tag]`. Invalid
input (e.g. an attribute key with spaces, or a login without hash) makes the tag report *Failed* in Tag
Assistant. Errors reported by tawk.to API callbacks are logged as well.

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://embed.tawk.to/*` |
| Accesses global variables | `dataLayer` (read/write/execute), `Tawk_API` and its hooks (read/write), `Tawk_API.visitor`, `.autoStart`, `.customStyle` (write), the API methods used by the actions and `Tawk_API.getStatus` (execute) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading state, consent state and buffered calls per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
