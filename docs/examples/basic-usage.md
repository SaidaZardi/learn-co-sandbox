# Basic Usage Examples

Below are template examples to fill in once code exists.

## Initialize and call a function
```ts
import { doThing } from 'yourpkg';

const result = doThing('input');
console.log(result);
```

## Call an HTTP endpoint
```bash
curl -X POST \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice"}' \
  https://api.example.com/v1/things
```

## Render a UI component
```tsx
import { Widget } from 'yourpkg/ui';

<Widget title="Hello" onClick={() => alert('clicked')} />
```
