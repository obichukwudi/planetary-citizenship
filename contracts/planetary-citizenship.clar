;; Planetary Citizenship NFT Contract
;; Users can mint NFTs representing citizenship to planets and moons

;; Non-Fungible Token Definition
(define-non-fungible-token planetary-citizenship uint)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-not-found (err u103))
(define-constant err-invalid-planet (err u104))

;; Data Variables
(define-data-var last-token-id uint u0)

;; Data Maps
(define-map token-metadata
  uint
  {
    planet-name: (string-ascii 50),
    citizen-name: (string-ascii 100),
    citizenship-date: uint
  }
)

(define-map planet-citizen-count
  (string-ascii 50)
  uint
)

;; Private Functions
(define-private (is-valid-planet-name (name (string-ascii 50)))
  (or
    ;; Planets
    (is-eq name "Mercury")
    (is-eq name "Venus")
    (is-eq name "Earth")
    (is-eq name "Mars")
    (is-eq name "Jupiter")
    (is-eq name "Saturn")
    (is-eq name "Uranus")
    (is-eq name "Neptune")
    ;; Earth's Moon
    (is-eq name "Moon")
    ;; Mars Moons
    (is-eq name "Phobos")
    (is-eq name "Deimos")
    ;; Jupiter Moons
    (is-eq name "Io")
    (is-eq name "Europa")
    (is-eq name "Ganymede")
    (is-eq name "Callisto")
    ;; Saturn Moons
    (is-eq name "Titan")
    (is-eq name "Enceladus")
    (is-eq name "Rhea")
    ;; Uranus Moons
    (is-eq name "Titania")
    (is-eq name "Oberon")
    ;; Neptune Moons
    (is-eq name "Triton")
  )
)

;; Public Functions

;; Mint a new planetary citizenship NFT
(define-public (mint-citizenship (planet-name (string-ascii 50)) (citizen-name (string-ascii 100)))
  (let
    (
      (token-id (+ (var-get last-token-id) u1))
      (current-count (default-to u0 (map-get? planet-citizen-count planet-name)))
    )
    ;; Validate planet name
    (asserts! (is-valid-planet-name planet-name) err-invalid-planet)

    ;; Mint the NFT
    (try! (nft-mint? planetary-citizenship token-id tx-sender))

    ;; Store metadata
    (map-set token-metadata token-id {
      planet-name: planet-name,
      citizen-name: citizen-name,
      citizenship-date: block-height
    })

    ;; Update planet citizen count
    (map-set planet-citizen-count planet-name (+ current-count u1))

    ;; Update last token id
    (var-set last-token-id token-id)

    (ok token-id)
  )
)

;; Transfer citizenship NFT
(define-public (transfer (token-id uint) (sender principal) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender sender) err-not-token-owner)
    (nft-transfer? planetary-citizenship token-id sender recipient)
  )
)

;; Burn citizenship NFT (renounce citizenship)
(define-public (burn (token-id uint))
  (let
    (
      (token-owner (unwrap! (nft-get-owner? planetary-citizenship token-id) err-not-found))
    )
    (asserts! (is-eq tx-sender token-owner) err-not-token-owner)
    (nft-burn? planetary-citizenship token-id token-owner)
  )
)

;; Read-Only Functions

;; Get token metadata
(define-read-only (get-token-metadata (token-id uint))
  (map-get? token-metadata token-id)
)

;; Get token owner
(define-read-only (get-owner (token-id uint))
  (ok (nft-get-owner? planetary-citizenship token-id))
)

;; Get total citizens for a planet
(define-read-only (get-planet-population (planet-name (string-ascii 50)))
  (default-to u0 (map-get? planet-citizen-count planet-name))
)

;; Get last minted token ID
(define-read-only (get-last-token-id)
  (ok (var-get last-token-id))
)

;; Get token URI (for NFT marketplaces)
(define-read-only (get-token-uri (token-id uint))
  (ok (some "ipfs://planetary-citizenship/{id}"))
)
