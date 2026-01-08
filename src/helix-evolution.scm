;;; Helix of Evolution - Executable Implementation
;;; Based on Eric Schwarz's Metamodel (1993)
;;;
;;; This module implements the helical pattern representing the long-term
;;; evolution of self-organizing systems through complexification to autonomy.
;;;
;;; The helix extends the flat spiral model to three planes of reality:
;;; - Physical Plane (space-time structures)
;;; - Logical Plane (networks of relations)
;;; - Existential Plane (emerging totality)
;;;
;;; Each plane contains a complete spiral cycle, creating a 3D helical
;;; trajectory from physical emergence to autonomous existence.

;;;============================================================================
;;; HELIX STRUCTURE
;;; 11 stages across 3 planes, with 4 phases per plane
;;;============================================================================

;; Helix stage structure
(define (make-helix-stage number name plane phase description mechanisms outcomes)
  (list 'helix-stage number name plane phase description mechanisms outcomes))

(define (stage-number stage) (list-ref stage 1))
(define (stage-name stage) (list-ref stage 2))
(define (stage-plane stage) (list-ref stage 3))
(define (stage-phase stage) (list-ref stage 4))
(define (stage-description stage) (list-ref stage 5))
(define (stage-mechanisms stage) (list-ref stage 6))
(define (stage-outcomes stage) (list-ref stage 7))

;;;============================================================================
;;; PHYSICAL PLANE STAGES (1-4)
;;; Emergence as dissipative structure
;;;============================================================================

(define stage-1-non-isolation
  (make-helix-stage
   1
   "Non-Isolation and Matter Cycles"
   'physical
   'stability
   "Initial emergence as dissipative structure with matter/energy exchange"
   '(matter-cycling energy-exchange open-system)
   '(dissipative-structure far-from-equilibrium)))

(define stage-2-entropic-drift
  (make-helix-stage
   2
   "Entropic Drift"
   'physical
   'tropic-drift
   "Internal or external energy dissipation leading to uniformisation"
   '(energy-dissipation entropy-increase degradation)
   '(ageing wear decrease-of-differences)))

(define stage-3-feedback-loops
  (make-helix-stage
   3
   "Appearance of Feedback Loops"
   'physical
   'fluctuations
   "Generators of differentiation emerge through fluctuations"
   '(positive-feedback differentiation-generators amplification)
   '(pattern-formation structure-emergence)))

(define stage-4-morphogenesis
  (make-helix-stage
   4
   "Morphogenesis"
   'physical
   'metamorphosis
   "Creation of space-time forms through integration and differentiation"
   '(integration differentiation form-creation)
   '(space-time-structures physical-organization)))

;;;============================================================================
;;; LOGICAL PLANE STAGES (5-8)
;;; Emergence of self-producing organization
;;;============================================================================

(define stage-5-homeostasis
  (make-helix-stage
   5
   "Homeostasis"
   'logical
   'stability
   "Stability through self-regulation in the plane of information"
   '(negative-feedback self-regulation equilibrium-maintenance)
   '(functional-stability cybernetic-control)))

(define stage-6-information-drift
  (make-helix-stage
   6
   "Information Drift"
   'logical
   'tropic-drift
   "Diffusion of information leading to complexification"
   '(information-diffusion difference-increase complexity-growth)
   '(horizontal-cycles vertical-cycles hypercycles hierarchisation)))

(define stage-7-positive-logic-cycles
  (make-helix-stage
   7
   "Appearance of Positive Logic Cycles"
   'logical
   'fluctuations
   "Producers of their supporting producing processes"
   '(autocatalysis self-production circular-causality)
   '(network-emergence process-production)))

(define stage-8-autopoiesis
  (make-helix-stage
   8
   "Autopoiesis"
   'logical
   'metamorphosis
   "Creation of self-producing organization with emergence of autoreference"
   '(self-production autoreference machine-network-dialogue)
   '(living-organization self-maintaining-unity)))

;;;============================================================================
;;; EXISTENTIAL PLANE STAGES (9-11)
;;; Emergence of autonomous identity
;;;============================================================================

(define stage-9-self-reference
  (make-helix-stage
   9
   "Self-Reference"
   'existential
   'stability
   "Autonomy through self-referential loops in the plane of totality"
   '(self-reference identity-maintenance autonomy)
   '(being-emergence consciousness-potential)))

(define stage-10-referential-drift
  (make-helix-stage
   10
   "Referential Drift"
   'existential
   'tropic-drift
   "Intensification of self-reference and integration of differences"
   '(self-reference-intensification difference-integration identisation)
   '(identity-creation consciousness-emergence)))

(define stage-11-autogenesis
  (make-helix-stage
   11
   "Autogenesis"
   'existential
   'metamorphosis
   "Creation of entity producing its own rules of production"
   '(self-referential-ontogenesis rule-production operational-closure)
   '(strict-autonomy ultimate-circularity)))

;; All helix stages
(define helix-stages
  (list stage-1-non-isolation
        stage-2-entropic-drift
        stage-3-feedback-loops
        stage-4-morphogenesis
        stage-5-homeostasis
        stage-6-information-drift
        stage-7-positive-logic-cycles
        stage-8-autopoiesis
        stage-9-self-reference
        stage-10-referential-drift
        stage-11-autogenesis))

;;;============================================================================
;;; PLANE DEFINITIONS
;;; Three ontological planes with their characteristics
;;;============================================================================

(define (make-plane name domain category stages drift-type stabilizing-cycle creative-cycle)
  (list 'plane name domain category stages drift-type stabilizing-cycle creative-cycle))

(define plane-physical
  (make-plane
   'physical
   "Energy-Matter"
   'objects
   '(1 2 3 4)
   "Entropic drift toward uniformity"
   "Vortices: matter recycling, ecological cycles (Stage 1)"
   "Self-organization: morphogenesis (Stage 4)"))

(define plane-logical
  (make-plane
   'logical
   "Information"
   'relations
   '(5 6 7 8)
   "Information drift toward complexity"
   "Self-regulation: homeostasy (Stage 5)"
   "Self-production: autopoiesis (Stage 8)"))

(define plane-existential
  (make-plane
   'existential
   "Totality"
   'whole
   '(9 10 11)
   "Existential drift toward existence"
   "Existential self-reference: autonomy (Stage 9)"
   "Self-creation: autogenesis (Stage 11)"))

(define three-planes (list plane-physical plane-logical plane-existential))

;;;============================================================================
;;; HELIX STATE MACHINE
;;; Track system evolution through the helix
;;;============================================================================

;; Helix state structure
(define (make-helix-state stage-number plane complexity autonomy consciousness)
  (list 'helix-state stage-number plane complexity autonomy consciousness))

(define (helix-stage-num state) (list-ref state 1))
(define (helix-plane state) (list-ref state 2))
(define (helix-complexity state) (list-ref state 3))
(define (helix-autonomy state) (list-ref state 4))
(define (helix-consciousness state) (list-ref state 5))

;; Stage transition rules
(define helix-transitions
  '((1 . (2))      ; Non-isolation -> Entropic drift
    (2 . (3))      ; Entropic drift -> Feedback loops
    (3 . (4))      ; Feedback loops -> Morphogenesis
    (4 . (5))      ; Morphogenesis -> Homeostasis (plane transition)
    (5 . (6))      ; Homeostasis -> Information drift
    (6 . (7))      ; Information drift -> Positive logic cycles
    (7 . (8))      ; Positive logic cycles -> Autopoiesis
    (8 . (9))      ; Autopoiesis -> Self-reference (plane transition)
    (9 . (10))     ; Self-reference -> Referential drift
    (10 . (11))    ; Referential drift -> Autogenesis
    (11 . (11))))  ; Autogenesis -> Terminal (full autonomy)

;; Get next stage
(define (get-next-stage current-stage)
  (let ((transition (assoc current-stage helix-transitions)))
    (if transition
        (car (cdr transition))
        current-stage)))

;; Determine plane from stage number
(define (stage-to-plane stage-num)
  (cond
    ((<= stage-num 4) 'physical)
    ((<= stage-num 8) 'logical)
    (else 'existential)))

;;;============================================================================
;;; HELIX EVOLUTION DYNAMICS
;;; Simulate evolution through the helix
;;;============================================================================

;; Complexity evolution per stage
(define (evolve-helix-complexity current-complexity stage-num)
  (case stage-num
    ((1) (+ current-complexity 0.1))   ; Initial structure
    ((2) current-complexity)            ; Drift doesn't add complexity
    ((3) (+ current-complexity 0.15))   ; Feedback adds complexity
    ((4) (+ current-complexity 0.25))   ; Morphogenesis major increase
    ((5) current-complexity)            ; Homeostasis maintains
    ((6) (+ current-complexity 0.3))    ; Information drift increases
    ((7) (+ current-complexity 0.35))   ; Logic cycles major increase
    ((8) (+ current-complexity 0.4))    ; Autopoiesis major increase
    ((9) current-complexity)            ; Self-reference maintains
    ((10) (+ current-complexity 0.2))   ; Referential drift increases
    ((11) (+ current-complexity 0.5))   ; Autogenesis maximum increase
    (else current-complexity)))

;; Autonomy evolution per stage
(define (evolve-helix-autonomy current-autonomy stage-num)
  (case stage-num
    ((1) 0.05)                          ; Minimal autonomy
    ((2) 0.05)                          ; No change
    ((3) 0.1)                           ; Slight increase
    ((4) 0.15)                          ; Morphogenesis increases
    ((5) 0.2)                           ; Homeostasis increases
    ((6) 0.25)                          ; Information increases
    ((7) 0.35)                          ; Logic cycles increase
    ((8) 0.5)                           ; Autopoiesis major increase
    ((9) 0.65)                          ; Self-reference major increase
    ((10) 0.8)                          ; Referential drift increases
    ((11) 1.0)                          ; Full autonomy
    (else current-autonomy)))

;; Consciousness evolution per stage
(define (evolve-helix-consciousness current-consciousness stage-num)
  (case stage-num
    ((1 2 3 4) 0.0)                     ; No consciousness in physical plane
    ((5 6 7) 0.1)                       ; Proto-consciousness in logical
    ((8) 0.3)                           ; Autoreference emergence
    ((9) 0.5)                           ; Self-reference
    ((10) 0.7)                          ; Identity emergence
    ((11) 1.0)                          ; Full consciousness
    (else current-consciousness)))

;; Single step evolution
(define (helix-step state)
  (let* ((current-stage (helix-stage-num state))
         (current-complexity (helix-complexity state))
         (current-autonomy (helix-autonomy state))
         (current-consciousness (helix-consciousness state))
         
         ;; Compute next stage
         (next-stage (get-next-stage current-stage))
         (next-plane (stage-to-plane next-stage))
         
         ;; Evolve properties
         (next-complexity (evolve-helix-complexity current-complexity next-stage))
         (next-autonomy (evolve-helix-autonomy current-autonomy next-stage))
         (next-consciousness (evolve-helix-consciousness current-consciousness next-stage)))
    
    (make-helix-state next-stage next-plane next-complexity next-autonomy next-consciousness)))

;; Run helix simulation
(define (run-helix-simulation initial-state max-steps)
  (let loop ((state initial-state)
             (step 0)
             (trajectory '()))
    (if (or (>= step max-steps)
            (= (helix-stage-num state) 11))
        (reverse (cons (list step state) trajectory))
        (let ((new-state (helix-step state)))
          (loop new-state 
                (+ step 1) 
                (cons (list step state) trajectory))))))

;;;============================================================================
;;; HELIX GEOMETRY
;;; 3D coordinates for visualization
;;;============================================================================

;; Convert stage to 3D helix coordinates
;; The helix rises through three planes with spiral motion in each
(define (stage-to-3d-coordinates stage-num)
  (let* ((plane (stage-to-plane stage-num))
         (plane-height (case plane
                         ((physical) 0)
                         ((logical) 1)
                         ((existential) 2)))
         ;; Position within plane (0-3 for physical/logical, 0-2 for existential)
         (in-plane-position (case plane
                              ((physical) (- stage-num 1))
                              ((logical) (- stage-num 5))
                              ((existential) (- stage-num 9))))
         ;; Angle in spiral (90 degrees per stage within plane)
         (angle (* in-plane-position 90))
         ;; Radius (increases slightly with stage)
         (radius (+ 1 (* 0.1 stage-num)))
         ;; Convert to Cartesian
         (x (* radius (cos (* angle (/ 3.14159 180)))))
         (y (* radius (sin (* angle (/ 3.14159 180)))))
         (z plane-height))
    (list x y z)))

;; Generate full helix coordinates
(define (generate-helix-coordinates)
  (map (lambda (stage-num)
         (list stage-num (stage-to-3d-coordinates stage-num)))
       '(1 2 3 4 5 6 7 8 9 10 11)))

;;;============================================================================
;;; PLANE TRANSITIONS
;;; Critical transitions between planes
;;;============================================================================

;; Physical to Logical transition (Stage 4 -> 5)
(define transition-physical-to-logical
  '(transition
    (from-plane physical)
    (to-plane logical)
    (from-stage 4)
    (to-stage 5)
    (name "Morphogenesis to Homeostasis")
    (description "Transition from physical form creation to logical self-regulation")
    (mechanism "Emergence of cybernetic control from physical structure")
    (significance "Birth of information processing from matter organization")))

;; Logical to Existential transition (Stage 8 -> 9)
(define transition-logical-to-existential
  '(transition
    (from-plane logical)
    (to-plane existential)
    (from-stage 8)
    (to-stage 9)
    (name "Autopoiesis to Self-Reference")
    (description "Transition from self-production to self-reference")
    (mechanism "Emergence of identity from autopoietic organization")
    (significance "Birth of consciousness from living organization")))

(define plane-transitions
  (list transition-physical-to-logical
        transition-logical-to-existential))

;;;============================================================================
;;; HELIX SUMMARY TABLES
;;; As presented in the original paper
;;;============================================================================

;; Triple Tropic Drift summary
(define triple-tropic-drift
  '(summary
    (name "Triple Tropic Drift")
    (columns ("Drift Type" "Direction" "Stage"))
    (rows
      (("Entropic drift" "toward uniformity" 2)
       ("Information drift" "toward complexity" 6)
       ("Existential drift" "toward existence" 10)))))

;; Three Stabilizing Cycles summary
(define three-stabilizing-cycles
  '(summary
    (name "Three Stabilizing Cycles")
    (columns ("Cycle" "Stage"))
    (rows
      (("Vortices: matter recycling, ecological cycles" 1)
       ("Self-regulation: homeostasy" 5)
       ("Existential self-reference: autonomy" 9)))))

;; Three Creative Cycles summary
(define three-creative-cycles
  '(summary
    (name "Three Creative Cycles")
    (columns ("Cycle" "Stage"))
    (rows
      (("Self-organization: morphogenesis" 4)
       ("Self-production: autopoiesis" 8)
       ("Self-creation: autogenesis" 11)))))

;;;============================================================================
;;; HELIX ANALYSIS FUNCTIONS
;;;============================================================================

;; Check if system has reached a specific plane
(define (reached-plane? state target-plane)
  (let ((current-plane (helix-plane state)))
    (case target-plane
      ((physical) #t)  ; Always reached
      ((logical) (or (eq? current-plane 'logical) 
                     (eq? current-plane 'existential)))
      ((existential) (eq? current-plane 'existential))
      (else #f))))

;; Check if system is fully autonomous
(define (fully-autonomous? state)
  (= (helix-stage-num state) 11))

;; Check if system is autopoietic
(define (autopoietic? state)
  (>= (helix-stage-num state) 8))

;; Check if system is conscious
(define (conscious? state)
  (>= (helix-stage-num state) 9))

;; Get current stage info
(define (get-current-stage-info state)
  (let ((stage-num (helix-stage-num state)))
    (list-ref helix-stages (- stage-num 1))))

;;;============================================================================
;;; EXPORT FUNCTIONS
;;;============================================================================

;; Create initial helix state
(define (create-initial-helix-state)
  (make-helix-state 1 'physical 0.1 0.05 0.0))

;; Get helix summary
(define (helix-summary)
  '(helix-of-evolution
    (stages 11)
    (planes 3)
    (phases-per-plane 4)
    (key-principle "Nature uses same recipes across planes")
    (trajectory "From dissipative structure to autonomous consciousness")
    (outcome "Autogenesis - entity producing its own rules of production")))

;; Get stage by number
(define (get-stage-by-number num)
  (if (and (>= num 1) (<= num 11))
      (list-ref helix-stages (- num 1))
      #f))

;; Get all stages for a plane
(define (get-stages-for-plane plane-symbol)
  (filter (lambda (stage)
            (eq? (stage-plane stage) plane-symbol))
          helix-stages))

;;; End of Helix of Evolution Implementation
