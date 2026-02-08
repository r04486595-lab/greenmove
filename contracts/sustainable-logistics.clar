;; GreenMove: Blockchain Sustainable Logistics Index
;; A comprehensive system for ranking eco-friendly transport networks
;; Tracks carbon footprint, energy efficiency, and sustainability metrics

;; Contract Constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_UNAUTHORIZED (err u401))
(define-constant ERR_NOT_FOUND (err u404))
(define-constant ERR_ALREADY_EXISTS (err u409))
(define-constant ERR_INVALID_INPUT (err u400))
(define-constant ERR_INSUFFICIENT_BALANCE (err u402))
(define-constant ERR_INVALID_SCORE (err u403))
(define-constant ERR_NETWORK_INACTIVE (err u410))

;; Maximum values for validation
(define-constant MAX_CARBON_FOOTPRINT u10000) ;; tons CO2 per year
(define-constant MAX_ENERGY_EFFICIENCY u100)  ;; percentage
(define-constant MAX_RENEWABLE_ENERGY u100)   ;; percentage
(define-constant MAX_ROUTE_OPTIMIZATION u100) ;; percentage
(define-constant MIN_VEHICLES u1)
(define-constant MAX_VEHICLES u10000)
(define-constant SUSTAINABILITY_MULTIPLIER u10)

;; Data Variables
(define-data-var total-networks uint u0)
(define-data-var evaluation-fee uint u1000) ;; STX tokens required for evaluation
(define-data-var admin-address principal CONTRACT_OWNER)

;; Transport Network Structure
(define-map transport-networks
  { network-id: uint }
  {
    name: (string-ascii 64),
    owner: principal,
    carbon-footprint: uint,     ;; tons CO2 per year
    energy-efficiency: uint,    ;; percentage (0-100)
    renewable-energy: uint,     ;; percentage of renewable energy used (0-100)
    route-optimization: uint,   ;; route optimization score (0-100)
    vehicle-count: uint,        ;; number of vehicles in network
    active: bool,
    registration-block: uint,
    last-updated: uint
  }
)

;; Network Rankings and Scores
(define-map network-scores
  { network-id: uint }
  {
    sustainability-score: uint,  ;; calculated composite score (0-1000)
    carbon-efficiency: uint,     ;; carbon per vehicle ratio
    green-rating: uint,         ;; overall green rating (1-5 stars)
    rank: uint,                 ;; current ranking position
    evaluation-count: uint      ;; number of evaluations
  }
)

;; Evaluation History
(define-map evaluations
  { evaluation-id: uint }
  {
    network-id: uint,
    evaluator: principal,
    timestamp: uint,
    carbon-impact: uint,
    efficiency-rating: uint,
    sustainability-notes: (string-ascii 256)
  }
)

;; Network Categories for specialized ranking
(define-map network-categories
  { network-id: uint }
  {
    transport-type: (string-ascii 32), ;; "bus", "rail", "bike", "electric", "hybrid"
    coverage-area: (string-ascii 64),  ;; geographic coverage
    service-level: (string-ascii 32),  ;; "local", "regional", "national"
    specialization: (string-ascii 64)  ;; specific eco features
  }
)

;; Reward tracking for sustainable practices
(define-map sustainability-rewards
  { network-id: uint }
  {
    green-points: uint,
    carbon-credits: uint,
    efficiency-bonus: uint,
    total-rewards: uint
  }
)

;; Network Registration Function
(define-public (register-transport-network
    (name (string-ascii 64))
    (carbon-footprint uint)
    (energy-efficiency uint)
    (renewable-energy uint)
    (route-optimization uint)
    (vehicle-count uint)
    (transport-type (string-ascii 32))
    (coverage-area (string-ascii 64))
    (service-level (string-ascii 32))
  )
  (let
    (
      (network-id (+ (var-get total-networks) u1))
      (current-block burn-block-height)
    )
    ;; Validate inputs
    (asserts! (and 
      (> (len name) u0)
      (<= carbon-footprint MAX_CARBON_FOOTPRINT)
      (<= energy-efficiency MAX_ENERGY_EFFICIENCY)
      (<= renewable-energy MAX_RENEWABLE_ENERGY)
      (<= route-optimization MAX_ROUTE_OPTIMIZATION)
      (>= vehicle-count MIN_VEHICLES)
      (<= vehicle-count MAX_VEHICLES)
      (> (len transport-type) u0)
    ) ERR_INVALID_INPUT)
    
    ;; Store network data
    (map-set transport-networks
      { network-id: network-id }
      {
        name: name,
        owner: tx-sender,
        carbon-footprint: carbon-footprint,
        energy-efficiency: energy-efficiency,
        renewable-energy: renewable-energy,
        route-optimization: route-optimization,
        vehicle-count: vehicle-count,
        active: true,
        registration-block: current-block,
        last-updated: current-block
      }
    )
    
    ;; Store network category
    (map-set network-categories
      { network-id: network-id }
      {
        transport-type: transport-type,
        coverage-area: coverage-area,
        service-level: service-level,
        specialization: ""
      }
    )
    
    ;; Calculate initial sustainability score
    (let
      (
        (sustainability-score (calculate-sustainability-score 
          carbon-footprint energy-efficiency renewable-energy route-optimization vehicle-count))
        (carbon-efficiency (calculate-carbon-efficiency carbon-footprint vehicle-count))
        (green-rating (calculate-green-rating sustainability-score))
      )
      ;; Store initial scores
      (map-set network-scores
        { network-id: network-id }
        {
          sustainability-score: sustainability-score,
          carbon-efficiency: carbon-efficiency,
          green-rating: green-rating,
          rank: u0,
          evaluation-count: u0
        }
      )
      
      ;; Initialize rewards
      (map-set sustainability-rewards
        { network-id: network-id }
        {
          green-points: (/ sustainability-score u10),
          carbon-credits: (if (< carbon-footprint u1000) u50 u0),
          efficiency-bonus: (if (> energy-efficiency u80) u25 u0),
          total-rewards: u0
        }
      )
    )
    
    ;; Update total networks counter
    (var-set total-networks network-id)
    
    (ok network-id)
  )
)

;; Calculate Sustainability Score (0-1000 points)
(define-private (calculate-sustainability-score
    (carbon-footprint uint)
    (energy-efficiency uint)
    (renewable-energy uint)
    (route-optimization uint)
    (vehicle-count uint)
  )
  (let
    (
      ;; Carbon score: lower footprint = higher score
      (carbon-score (if (> carbon-footprint u0) 
        (/ (* u300 (- MAX_CARBON_FOOTPRINT carbon-footprint)) MAX_CARBON_FOOTPRINT) u0))
      
      ;; Efficiency score: higher efficiency = higher score
      (efficiency-score (* energy-efficiency u3))
      
      ;; Renewable energy score: higher renewable = higher score
      (renewable-score (* renewable-energy u2))
      
      ;; Route optimization score
      (optimization-score (* route-optimization u2))
      
      ;; Vehicle efficiency: bonus for right-sized fleet
      (fleet-efficiency (if (and (>= vehicle-count u10) (<= vehicle-count u500)) u50 u0))
      
      ;; Total score calculation
      (total-score (+ carbon-score efficiency-score renewable-score optimization-score fleet-efficiency))
    )
    (if (> total-score u1000) u1000 total-score)
  )
)

;; Calculate Carbon Efficiency (carbon per vehicle)
(define-private (calculate-carbon-efficiency (carbon-footprint uint) (vehicle-count uint))
  (if (> vehicle-count u0)
    (/ carbon-footprint vehicle-count)
    carbon-footprint
  )
)

;; Calculate Green Rating (1-5 stars based on sustainability score)
(define-private (calculate-green-rating (sustainability-score uint))
  (if (>= sustainability-score u800)
    u5
    (if (>= sustainability-score u600)
      u4
      (if (>= sustainability-score u400)
        u3
        (if (>= sustainability-score u200)
          u2
          u1
        )
      )
    )
  )
)

;; Update Network Metrics
(define-public (update-network-metrics
    (network-id uint)
    (carbon-footprint uint)
    (energy-efficiency uint)
    (renewable-energy uint)
    (route-optimization uint)
    (vehicle-count uint)
  )
  (let
    (
      (network (unwrap! (map-get? transport-networks { network-id: network-id }) ERR_NOT_FOUND))
    )
    ;; Only network owner can update
    (asserts! (is-eq tx-sender (get owner network)) ERR_UNAUTHORIZED)
    
    ;; Validate inputs
    (asserts! (and 
      (<= carbon-footprint MAX_CARBON_FOOTPRINT)
      (<= energy-efficiency MAX_ENERGY_EFFICIENCY)
      (<= renewable-energy MAX_RENEWABLE_ENERGY)
      (<= route-optimization MAX_ROUTE_OPTIMIZATION)
      (>= vehicle-count MIN_VEHICLES)
      (<= vehicle-count MAX_VEHICLES)
    ) ERR_INVALID_INPUT)
    
    ;; Update network data
    (map-set transport-networks
      { network-id: network-id }
      (merge network {
        carbon-footprint: carbon-footprint,
        energy-efficiency: energy-efficiency,
        renewable-energy: renewable-energy,
        route-optimization: route-optimization,
        vehicle-count: vehicle-count,
        last-updated: burn-block-height
      })
    )
    
    ;; Recalculate scores
    (let
      (
        (new-sustainability-score (calculate-sustainability-score 
          carbon-footprint energy-efficiency renewable-energy route-optimization vehicle-count))
        (new-carbon-efficiency (calculate-carbon-efficiency carbon-footprint vehicle-count))
        (new-green-rating (calculate-green-rating new-sustainability-score))
        (current-scores (unwrap! (map-get? network-scores { network-id: network-id }) ERR_NOT_FOUND))
      )
      ;; Update scores
      (map-set network-scores
        { network-id: network-id }
        (merge current-scores {
          sustainability-score: new-sustainability-score,
          carbon-efficiency: new-carbon-efficiency,
          green-rating: new-green-rating,
          evaluation-count: (+ (get evaluation-count current-scores) u1)
        })
      )
    )
    
    (ok true)
  )
)

;; Submit Network Evaluation
(define-public (submit-evaluation
    (network-id uint)
    (carbon-impact uint)
    (efficiency-rating uint)
    (sustainability-notes (string-ascii 256))
  )
  (let
    (
      (evaluation-id (+ (var-get total-networks) u1000)) ;; Simple ID generation
      (network (unwrap! (map-get? transport-networks { network-id: network-id }) ERR_NOT_FOUND))
    )
    ;; Validate network is active
    (asserts! (get active network) ERR_NETWORK_INACTIVE)
    
    ;; Validate rating inputs
    (asserts! (and
      (<= carbon-impact u100)
      (<= efficiency-rating u100)
      (> (len sustainability-notes) u0)
    ) ERR_INVALID_INPUT)
    
    ;; Store evaluation
    (map-set evaluations
      { evaluation-id: evaluation-id }
      {
        network-id: network-id,
        evaluator: tx-sender,
        timestamp: burn-block-height,
        carbon-impact: carbon-impact,
        efficiency-rating: efficiency-rating,
        sustainability-notes: sustainability-notes
      }
    )
    
    ;; Update evaluation count
    (let
      (
        (current-scores (unwrap! (map-get? network-scores { network-id: network-id }) ERR_NOT_FOUND))
      )
      (map-set network-scores
        { network-id: network-id }
        (merge current-scores {
          evaluation-count: (+ (get evaluation-count current-scores) u1)
        })
      )
    )
    
    (ok evaluation-id)
  )
)

;; Get Network Information
(define-read-only (get-network-info (network-id uint))
  (match (map-get? transport-networks { network-id: network-id })
    network (ok network)
    ERR_NOT_FOUND
  )
)

;; Get Network Scores
(define-read-only (get-network-scores (network-id uint))
  (match (map-get? network-scores { network-id: network-id })
    scores (ok scores)
    ERR_NOT_FOUND
  )
)

;; Get Network Category
(define-read-only (get-network-category (network-id uint))
  (match (map-get? network-categories { network-id: network-id })
    category (ok category)
    ERR_NOT_FOUND
  )
)

;; Get Top Sustainable Networks (simplified ranking)
(define-read-only (get-top-networks (limit uint))
  (ok {
    message: "Top sustainable networks by score",
    total-registered: (var-get total-networks),
    ranking-method: "sustainability-score"
  })
)

;; Get Network Statistics
(define-read-only (get-network-statistics)
  (ok {
    total-networks: (var-get total-networks),
    evaluation-fee: (var-get evaluation-fee),
    contract-version: "1.0.0"
  })
)

;; Admin Functions
(define-public (set-evaluation-fee (new-fee uint))
  (begin
    (asserts! (is-eq tx-sender (var-get admin-address)) ERR_UNAUTHORIZED)
    (var-set evaluation-fee new-fee)
    (ok true)
  )
)

(define-public (deactivate-network (network-id uint))
  (let
    (
      (network (unwrap! (map-get? transport-networks { network-id: network-id }) ERR_NOT_FOUND))
    )
    (asserts! (or 
      (is-eq tx-sender (get owner network))
      (is-eq tx-sender (var-get admin-address))
    ) ERR_UNAUTHORIZED)
    
    (map-set transport-networks
      { network-id: network-id }
      (merge network { active: false })
    )
    
    (ok true)
  )
)
