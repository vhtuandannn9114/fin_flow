---
description: "Flutter performance optimization: widget rebuilds, memory management, asset optimization"
alwaysApply: true
---
# Flutter Performance

## Widget Rebuild Optimization

### Use const Constructors

```dart
// ❌ BAD — creates new widget every build
Widget build(BuildContext context) {
  return Column(
    children: [
      Text('Hello'),
      SizedBox(height: 16),
      Icon(Icons.star),
    ],
  );
}

// ✅ GOOD — widgets created once, reused forever
Widget build(BuildContext context) {
  return Column(
    children: const [
      Text('Hello'),
      SizedBox(height: 16),
      Icon(Icons.star),
    ],
  );
}
```

**Rule:** If a widget's constructor parameters are all `const` or literals, mark the widget `const`.

### Scope Rebuilds with Selectors

```dart
// ❌ BAD — entire widget rebuilds on any cart change
BlocBuilder<CartBloc, CartState>(
  builder: (context, state) {
    return Badge(
      label: Text('${state.items.length}'),  // Only need item count
      child: const Icon(Icons.shopping_cart),
    );
  },
)

// ✅ GOOD — rebuilds only when item count changes
BlocSelector<CartBloc, CartState, int>(
  selector: (state) => state.items.length,
  builder: (context, itemCount) {
    return Badge(
      label: Text('$itemCount'),
      child: const Icon(Icons.shopping_cart),
    );
  },
)

// Riverpod equivalent
Consumer(
  builder: (context, ref, child) {
    final count = ref.watch(cartProvider.select((cart) => cart.length));
    return Badge(label: Text('$count'));
  },
)
```

### Extract Static Children

```dart
// ❌ BAD — entire Column rebuilds
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int _counter = 0;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpensiveHeader(),      // Rebuilds unnecessarily
        Text('Count: $_counter'),
        ExpensiveFooter(),      // Rebuilds unnecessarily
      ],
    );
  }
}

// ✅ GOOD — only counter rebuilds
class _MyWidgetState extends State<MyWidget> {
  int _counter = 0;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveHeader(),
        Text('Count: $_counter'),
        const ExpensiveFooter(),
      ],
    );
  }
}
```

## Expensive Operations

### Never Compute in build()

```dart
// ❌ BAD — runs every rebuild
Widget build(BuildContext context) {
  final sortedItems = List<Item>.from(items)..sort();
  final filteredItems = items.where((i) => i.active).toList();
  final data = jsonDecode(jsonString);
  
  return ListView(children: sortedItems.map(ItemTile.new).toList());
}

// ✅ GOOD — compute once in state/notifier
@riverpod
class ItemsNotifier extends _$ItemsNotifier {
  @override
  List<Item> build() => [];
  
  List<Item> get sorted => [...state]..sort((a, b) => a.name.compareTo(b.name));
  List<Item> get active => state.where((i) => i.active).toList();
}

Widget build(BuildContext context, WidgetRef ref) {
  final sorted = ref.watch(itemsNotifierProvider.notifier).sorted;
  return ListView(children: sorted.map(ItemTile.new).toList());
}
```

### Lazy Lists

```dart
// ❌ BAD — creates all 10,000 widgets upfront
ListView(
  children: items.map((item) => ItemTile(item)).toList(),
)

// ✅ GOOD — creates widgets on demand
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemTile(items[index]),
)

// For grids
GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  itemCount: items.length,
  itemBuilder: (context, index) => ItemCard(items[index]),
)
```

## RepaintBoundary

Use to isolate frequently-repainting subtrees:

```dart
// ❌ BAD — animation repaints entire screen
Stack(
  children: [
    BackgroundWidget(),
    AnimatedWidget(...),  // Repaints everything above
    ForegroundWidget(),
  ],
)

// ✅ GOOD — only animated widget repaints
Stack(
  children: [
    const BackgroundWidget(),
    RepaintBoundary(
      child: AnimatedWidget(...),
    ),
    const ForegroundWidget(),
  ],
)
```

## Image Optimization

```dart
// ❌ BAD — loads full 4K image into memory
Image.network('https://example.com/large-image.jpg')

// ✅ GOOD — resizes in memory cache
CachedNetworkImage(
  imageUrl: 'https://example.com/large-image.jpg',
  memCacheWidth: 400,   // Resize to 400px width in cache
  memCacheHeight: 300,  // Resize to 300px height
  placeholder: (context, url) => const ShimmerPlaceholder(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
)

// Precache critical images
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  precacheImage(NetworkImage(imageUrl), context);
}
```

**Asset optimization:**
- Use WebP format (50% smaller than JPEG)
- Provide multiple resolutions (1x, 2x, 3x)
- Compress with tools like ImageOptim

## Memory Management

### Dispose Controllers

```dart
class _MyPageState extends State<MyPage> with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final TextEditingController _textController;
  late final ScrollController _scrollController;
  StreamSubscription? _subscription;
  
  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this);
    _textController = TextEditingController();
    _scrollController = ScrollController();
    _subscription = stream.listen(...);
  }
  
  @override
  void dispose() {
    _animController.dispose();
    _textController.dispose();
    _scrollController.dispose();
    _subscription?.cancel();
    super.dispose();
  }
}
```

### Avoid Memory Leaks

```dart
// ❌ BAD — holds reference after dispose
class _MyPageState extends State<MyPage> {
  Timer? _timer;
  
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {});  // Updates UI even after dispose!
    });
  }
}

// ✅ GOOD — cancels timer
@override
void dispose() {
  _timer?.cancel();
  super.dispose();
}
```

## Keys for List Performance

```dart
// ❌ BAD — no keys, Flutter can't optimize
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemTile(items[index]),
)

// ✅ GOOD — keys enable efficient reordering
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    final item = items[index];
    return ItemTile(
      key: ValueKey(item.id),  // Or Key(item.id)
      item: item,
    );
  },
)
```

## Performance Profiling

### Profile Mode (NOT Debug)

```bash
# Debug mode has performance overhead
flutter run --release  # Too aggressive optimization

# Profile mode — optimized but debuggable
flutter run --profile
```

### DevTools Timeline

1. Open DevTools: `flutter pub global run devtools`
2. Go to **Performance** tab
3. Record timeline
4. Look for:
   - **Jank**: Frames > 16ms (60fps) or > 8ms (120fps)
   - **Expensive builds**: Long build times
   - **Shader compilation**: First-frame jank

### Memory Profiling

1. **Allocation tracking**: Find memory leaks
2. **Snapshot comparison**: Before/after a feature
3. **Dispose verification**: Ensure controllers are freed

## Performance Targets

| Metric | Target | Critical |
|--------|--------|----------|
| Frame time | < 16ms | < 8ms (120fps) |
| Startup (cold) | < 2s | < 1s |
| Startup (warm) | < 1s | < 500ms |
| Memory (idle) | < 150MB | < 100MB |
| APK size | < 20MB | < 15MB |

## Bundle Size Optimization

```bash
# Analyze what's in your APK
flutter build apk --analyze-size
flutter build appbundle --analyze-size

# Split per ABI (reduces size by 50%)
flutter build apk --split-per-abi
```

### Reduce Bundle Size

- Remove unused assets
- Use vector graphics (SVG) over bitmaps
- Enable code shrinking (ProGuard)
- Compress images
- Lazy-load features
- Use deferred imports

```dart
// Deferred import for rarely-used features
import 'package:myapp/admin_panel.dart' deferred as admin;

void openAdmin() async {
  await admin.loadLibrary();
  Navigator.push(context, MaterialPageRoute(
    builder: (_) => admin.AdminPanel(),
  ));
}
```

## Performance Checklist

- [ ] `const` constructors used everywhere possible
- [ ] No expensive work in `build()`
- [ ] `ListView.builder` for long lists
- [ ] `RepaintBoundary` around animations
- [ ] Images cached and resized
- [ ] Controllers disposed
- [ ] Keys on list items
- [ ] No memory leaks
- [ ] Bundle size < 20MB
- [ ] No jank (frames < 16ms)
