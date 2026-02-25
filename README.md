## About the Project Source code

## Environment & Tools
- Xcode Version 26.2 (17C52)
- iOS iPhone Simulator 17 Pro (iOS26)


## How I Used AI
- Used AI to build  only UI and get some design(UX/UI) (for example: collection view on Home Screen and detail screen).
- Used AI to speedup the work with my design and though process.

## What I Changed or Rejected
- Implemented App Clip deep-link parsing for:
- `/collections/all`
- `/product/{product-handle}` (and tolerant handling for plural route where applicable)
-

## Key Technical Tradeoffs
- Used SwiftUI to build the app
- Used Reusable NavigationCoordinator, Router, DataSource, Repository, NetworkLayer, Domain, Entities, DTO, Invocation Router Store
- Created everything from experience and try to provide the clean code with design and scalability thinking as per given guidance from assignment
- Try to follow the guidelines and make sure UI is designed as per given information and testable with production grade code.



## What I Would Improve With More Time
- Many things we can work
- SwiftData || coreData for offline support or any cache store
- Accessibility || Voiceover
- UI can be better
- Unable to test on device on different Device variants for example iPad, iPhone with different sizes
- I might need to improve my reusable components ignorer to make more robust



## App Flow & Architeture diagram

UI + Navigation Flow (User Actions + Deep Links)
```mermaid
flowchart TD
  Launch["App Launch"] --> Root["ContentView"]
  Root --> Home["HomeView (root route)"]

  Home -->|"task { loadProducts() }"| HomeState["LoadState:\nidle/loading/loaded/error"]
  Home -->|"Search"| Filter["viewModel.filteredProducts"]
  Home -->|"Tap product card"| SelectProduct["routeStore.selectedProduct = product"]
  SelectProduct --> PushDetails["coordinator.push(.enterDetails)"]
  PushDetails --> Details["DetailsView"]

  Home -->|"Tap cart button"| PushCartFromHome["coordinator.push(.cart)"]
  PushCartFromHome --> Cart["CartView"]

  Details -->|"Tap cart button"| PushCartFromDetails["coordinator.push(.cart)"]
  PushCartFromDetails --> Cart

  Details -->|"Add to Cart"| CartState["viewModel.cartItems update\nbadge/subtotal recomputed"]
  Cart -->|"Increment / Decrement / Delete"| CartState

  Cart -->|"Empty state: Continue Shopping"| PopRoot["coordinator.popToRoot()"]
  PopRoot --> Home

  subgraph "App Clip Deep Link Flow"
    ClipInvoke["onContinueUserActivity"] --> ParseURL["routeStore.handleInvocationURL(url)"]
    ParseURL --> Pending["pendingDeepLink"]
    Pending --> Observe["ContentView.onChange(pendingDeepLink)"]
    Observe --> Branch{"Deep link type?"}
    Branch -->|"catalog"| ConsumeCatalog["routeStore.consumeDeepLink()"]
    Branch -->|"product(handle)"| ResolveHandle["viewModel.product(forHandle:)"]
    ResolveHandle -->|"found"| SelectDL["routeStore.selectedProduct = product"]
    SelectDL --> PushDL["coordinator.push(.enterDetails)"]
    PushDL --> Details
    ResolveHandle --> ConsumeProduct["routeStore.consumeDeepLink()"]
    PushDL --> ConsumeProduct
  end

```
  
UI Design / Composition Diagram (As Implemented)

```mermaid
flowchart LR
  subgraph "Shared Design Language"
    SD1["System-native SwiftUI look"]
    SD2["ContentUnavailableView\n(empty/error states)"]
    SD3["CTA buttons: .borderedProminent"]
    SD4["Glass bars: .ultraThinMaterial"]
    SD5["Async image loading via RemoteImage\n+ placeholder + Shopify CDN width hint"]
  end

  subgraph "HomeView"
    H1["Navigation title + large title"]
    H2["Searchable catalog"]
    H3["Toolbar cart button + CartBadge"]
    H4["State-driven body\nloading / loaded / error"]
    H5["Loaded state:\nScrollView + LazyVGrid(adaptive min 160)"]
    H6["ProductCard\nimage + vendor + title + price"]
  end

  subgraph "DetailsView"
    D1["Inline title + cart toolbar"]
    D2["Image gallery:\nTabView pager + custom dots"]
    D3["Product header:\nvendor/title/price/compare-at"]
    D4["VariantPicker:\nsingle or multi-dimension chips"]
    D5["Description section (bodyText)"]
    D6["Sticky add-to-cart bar\nprice + CTA + added animation"]
  end

  subgraph "CartView"
    C1["Empty state:\nContentUnavailableView + Continue Shopping"]
    C2["Cart list:\nRemoteImage + title + variant + line total"]
    C3["Quantity stepper (+ / - / trash)"]
    C4["Sticky checkout bar:\nsubtotal + checkout CTA (placeholder)"]
  end

  subgraph "Shared Components"
    SC1["ProductCard"]
    SC2["RemoteImage"]
    SC3["VariantPicker / VariantChip"]
    SC4["CartBadge"]
  end

  H1 --> H2 --> H3 --> H4 --> H5 --> H6
  D1 --> D2 --> D3 --> D4 --> D5 --> D6
  C1 --> C2 --> C3 --> C4

  H6 --> SC1
  D2 --> SC2
  C2 --> SC2
  D4 --> SC3
  H3 --> SC4
  D1 --> SC4

  SD1 --> H1
  SD1 --> D1
  SD1 --> C1
  SD2 --> H4
  SD2 --> C1
  SD3 --> D6
  SD3 --> C4
  SD4 --> D6
  SD4 --> C4
  SD5 --> SC2

```

￼| <img width="337" height="696" alt="Screenshot 2026-02-25 at 4 52 37 AM" src="https://github.com/user-attachments/assets/33c76ab9-0bcc-4186-b219-dd9b703d2554" /> |

 | <img width="330" height="764" alt="Screenshot 2026-02-25 at 4 53 08 AM" src="https://github.com/user-attachments/assets/c6bacf21-3e35-443a-8bd0-69268fb57f80" /> |
 
 | <img width="328" height="757" alt="Screenshot 2026-02-25 at 4 53 28 AM" src="https://github.com/user-attachments/assets/21facef8-c39c-429e-871b-e49d79ff017a" /> |


￼
