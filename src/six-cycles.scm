;;; Six Cycles of Viable Systems - Executable Implementation
;;; Based on Eric Schwarz's Metamodel (1993)
;;;
;;; This module implements the six cycles that define viable natural systems
;;; as represented in the three physical, logical and existential planes.
;;;
;;; The six cycles consist of:
;;; - 3 Homogeneous Cycles (connect terms of same nature)
;;; - 3 Heterogeneous Cycles (connect terms of different nature)
;;;
;;; Together they form the complete operational closure of a viable system,
;;; with only the entropic drift arrow coming from outside.

;;;============================================================================
;;; CYCLE STRUCTURE
;;; Each cycle connects elements within or between planes
;;;============================================================================

;; Cycle structure definition
(define (make-cycle number name type planes description mechanism function 
                    components emergence significance)
  (list 'cycle number name type planes description mechanism function 
        components emergence significance))

(define (cycle-number c) (list-ref c 1))
(define (cycle-name c) (list-ref c 2))
(define (cycle-type c) (list-ref c 3))
(define (cycle-planes c) (list-ref c 4))
(define (cycle-description c) (list-ref c 5))
(define (cycle-mechanism c) (list-ref c 6))
(define (cycle-function c) (list-ref c 7))
(define (cycle-components c) (list-ref c 8))
(define (cycle-emergence c) (list-ref c 9))
(define (cycle-significance c) (list-ref c 10))

;;;============================================================================
;;; HOMOGENEOUS CYCLES
;;; Connect terms of the same nature within a single plane
;;;============================================================================

;; Cycle 1: Matter Recycling (Ecological Recycling)
;; Physical Plane - connects positions x and y
(define cycle-1-matter-recycling
  (make-cycle
   1
   "Matter Recycling"
   'homogeneous
   '(physical physical)
   "Ecological recycling of matter whereby matter moves alternatively from one point (x) to another point (y) in the same space"
   "Cyclic matter-energy exchange between spatial positions"
   "Insuring dynamical stability of the organism through metabolism"
   '(matter-flux energy-exchange spatial-cycling)
   "Dissipative structure maintenance"
   "Foundation of physical existence - the organism as open thermodynamic system"))

;; Cycle 2: Homeostatic Loop
;; Logical Plane - connects input and output of black box
(define cycle-2-homeostatic-loop
  (make-cycle
   2
   "Homeostatic Loop"
   'homogeneous
   '(logical logical)
   "Connecting the input and the output of a 'black box' in the relational space of cybernetics"
   "Negative feedback loop maintaining set-point"
   "Complex organization of logical relations defining the organism as a functional unit"
   '(negative-feedback retroactive-cycles hypercycles)
   "Functional stability through self-regulation"
   "The cybernetic principle - maintaining identity through change"))

;; Cycle 3: Auto-referential Loop
;; Existential Plane - connects object (machine) and its image (network)
(define cycle-3-autoreferential-loop
  (make-cycle
   3
   "Auto-referential Loop"
   'homogeneous
   '(existential existential)
   "Connecting an object (a machine) and its image (its abstract network) in the totality space"
   "Self-reference between being and its self-model"
   "Existing being emerging from dialogue between itself and its own image"
   '(self-model identity-loop consciousness-circuit)
   "Consciousness and autonomy"
   "The closer the image from the object, the closer the being to autonomy"))

;;;============================================================================
;;; HETEROGENEOUS CYCLES
;;; Connect terms of different nature across planes
;;;============================================================================

;; Cycle 4: Morphogenetic Positive Feedback Loop
;; Physical Plane internal - connects different physical parameters (p and q)
(define cycle-4-morphogenetic-loop
  (make-cycle
   4
   "Morphogenetic Positive Feedback Loop"
   'heterogeneous
   '(physical physical)  ; Same plane but different parameters
   "Relating two different physical parameters (p and q) that re-enforce each other"
   "Positive feedback between different physical variables"
   "Self-organizing positive feedback loops creating space-time forms"
   '(positive-feedback differentiation integration morphogenesis)
   "Physical structure and form"
   "The creative principle in the physical world - order from chaos"))

;; Cycle 5: Autopoietic Loop
;; Connects Physical and Logical planes
(define cycle-5-autopoietic-loop
  (make-cycle
   5
   "Autopoietic Loop"
   'heterogeneous
   '(physical logical)
   "Connecting the two irreducible and nevertheless inseparable worlds of physical objects and logical relations"
   "Dialogue between physical machine and logical network"
   "Regeneration of the logical network thanks to the metabolic processes"
   '(machine-network-coupling production-organization self-production)
   "Autoreference and living organization"
   "The pertinent logic of living systems - compatible and mutually constructive dialogue between 'the machine' and 'the ghost'"))

;; Cycle 6: Autogenetic Metaloop
;; Connects Logical and Existential planes
(define cycle-6-autogenetic-metaloop
  (make-cycle
   6
   "Autogenetic Metaloop"
   'heterogeneous
   '(logical existential)
   "Between an existing whole and its autopoietic loop - metacoupling between identity emerging from autopoietic dialogue and the autopoietic dialogue itself"
   "Influence of the entity as a whole on the rules of its own production"
   "Creation and regeneration of the organic unit as an existing whole"
   '(metacoupling identity-production rule-generation)
   "Full autonomy and autogenesis"
   "The intensity of this dialogue measures the degree of autonomy"))

;; All six cycles
(define six-cycles
  (list cycle-1-matter-recycling
        cycle-2-homeostatic-loop
        cycle-3-autoreferential-loop
        cycle-4-morphogenetic-loop
        cycle-5-autopoietic-loop
        cycle-6-autogenetic-metaloop))

;;;============================================================================
;;; CYCLE CLASSIFICATION
;;;============================================================================

;; Homogeneous cycles
(define homogeneous-cycles
  (list cycle-1-matter-recycling
        cycle-2-homeostatic-loop
        cycle-3-autoreferential-loop))

;; Heterogeneous cycles
(define heterogeneous-cycles
  (list cycle-4-morphogenetic-loop
        cycle-5-autopoietic-loop
        cycle-6-autogenetic-metaloop))

;; Cycles by plane
(define (cycles-involving-plane plane-symbol)
  (filter (lambda (c)
            (member plane-symbol (cycle-planes c)))
          six-cycles))

;;;============================================================================
;;; CYCLE STATE MACHINE
;;; Model the activity of cycles in a viable system
;;;============================================================================

;; Cycle activity state
(define (make-cycle-state cycle-num active? strength coupling-strength)
  (list 'cycle-state cycle-num active? strength coupling-strength))

(define (cycle-state-num cs) (list-ref cs 1))
(define (cycle-state-active? cs) (list-ref cs 2))
(define (cycle-state-strength cs) (list-ref cs 3))
(define (cycle-state-coupling cs) (list-ref cs 4))

;; System viability state (all six cycles)
(define (make-viability-state c1 c2 c3 c4 c5 c6)
  (list 'viability-state c1 c2 c3 c4 c5 c6))

(define (get-cycle-state viability-state cycle-num)
  (list-ref viability-state cycle-num))

;;;============================================================================
;;; CYCLE DYNAMICS
;;; How cycles interact and influence each other
;;;============================================================================

;; Cycle dependencies
;; Each cycle depends on certain other cycles being active
(define cycle-dependencies
  '((1 . ())           ; Matter recycling - foundational, no dependencies
    (2 . (1))          ; Homeostasis requires matter recycling
    (3 . (2))          ; Self-reference requires homeostasis
    (4 . (1))          ; Morphogenesis requires matter recycling
    (5 . (1 2 4))      ; Autopoiesis requires physical and logical foundations
    (6 . (2 3 5))))    ; Autogenesis requires all lower cycles

;; Check if cycle can be active given other cycle states
(define (cycle-can-activate? cycle-num viability-state)
  (let* ((deps (cdr (assoc cycle-num cycle-dependencies)))
         (all-deps-active (if (null? deps)
                              #t
                              (fold (lambda (dep-num acc)
                                      (and acc 
                                           (cycle-state-active? 
                                            (get-cycle-state viability-state dep-num))))
                                    #t
                                    deps))))
    all-deps-active))

;; Cycle strength evolution
;; Strength increases when dependencies are strong, decreases otherwise
(define (evolve-cycle-strength current-strength cycle-num viability-state)
  (let* ((deps (cdr (assoc cycle-num cycle-dependencies)))
         (dep-strength-sum (if (null? deps)
                               1.0
                               (fold (lambda (dep-num acc)
                                       (+ acc (cycle-state-strength 
                                               (get-cycle-state viability-state dep-num))))
                                     0.0
                                     deps)))
         (dep-count (max 1 (length deps)))
         (avg-dep-strength (/ dep-strength-sum dep-count))
         ;; Strength tends toward average of dependencies
         (strength-delta (* 0.1 (- avg-dep-strength current-strength))))
    (max 0.0 (min 1.0 (+ current-strength strength-delta)))))

;;;============================================================================
;;; CYCLE COUPLING MATRIX
;;; How cycles couple with each other
;;;============================================================================

;; Coupling strength between cycles
;; Higher values indicate stronger mutual influence
(define cycle-coupling-matrix
  '((1 . ((1 . 1.0) (2 . 0.5) (3 . 0.2) (4 . 0.8) (5 . 0.6) (6 . 0.3)))
    (2 . ((1 . 0.5) (2 . 1.0) (3 . 0.6) (4 . 0.3) (5 . 0.7) (6 . 0.5)))
    (3 . ((1 . 0.2) (2 . 0.6) (3 . 1.0) (4 . 0.2) (5 . 0.5) (6 . 0.8)))
    (4 . ((1 . 0.8) (2 . 0.3) (3 . 0.2) (4 . 1.0) (5 . 0.7) (6 . 0.4)))
    (5 . ((1 . 0.6) (2 . 0.7) (3 . 0.5) (4 . 0.7) (5 . 1.0) (6 . 0.8)))
    (6 . ((1 . 0.3) (2 . 0.5) (3 . 0.8) (4 . 0.4) (5 . 0.8) (6 . 1.0)))))

;; Get coupling between two cycles
(define (get-coupling cycle-a cycle-b)
  (let* ((row (cdr (assoc cycle-a cycle-coupling-matrix)))
         (coupling (cdr (assoc cycle-b row))))
    coupling))

;;;============================================================================
;;; VIABILITY ASSESSMENT
;;; Determine if a system is viable based on cycle states
;;;============================================================================

;; Minimum requirements for viability at each level
(define viability-requirements
  '((physical . (1))           ; Minimum: matter recycling
    (living . (1 2 4 5))       ; Living: + homeostasis, morphogenesis, autopoiesis
    (conscious . (1 2 3 4 5 6)) ; Conscious: all six cycles
    (autonomous . (1 2 3 4 5 6)))) ; Autonomous: all six at high strength

;; Check viability level
(define (assess-viability-level viability-state)
  (let* ((active-cycles (filter (lambda (n)
                                  (cycle-state-active? 
                                   (get-cycle-state viability-state n)))
                                '(1 2 3 4 5 6)))
         (has-all-physical (member 1 active-cycles))
         (has-all-living (and (member 1 active-cycles)
                              (member 2 active-cycles)
                              (member 4 active-cycles)
                              (member 5 active-cycles)))
         (has-all-conscious (= (length active-cycles) 6))
         (avg-strength (if (null? active-cycles)
                           0.0
                           (/ (fold (lambda (n acc)
                                      (+ acc (cycle-state-strength 
                                              (get-cycle-state viability-state n))))
                                    0.0
                                    active-cycles)
                              (length active-cycles)))))
    (cond
      ((and has-all-conscious (> avg-strength 0.8)) 'autonomous)
      (has-all-conscious 'conscious)
      (has-all-living 'living)
      (has-all-physical 'physical)
      (else 'non-viable))))

;;;============================================================================
;;; CYCLE VISUALIZATION DATA
;;; Generate data for the three-plane diagram
;;;============================================================================

;; Plane positions (vertical arrangement)
(define plane-positions
  '((physical . 0)
    (logical . 1)
    (existential . 2)))

;; Cycle positions within/between planes
(define cycle-positions
  '((1 . ((plane . physical) (type . within) (x . 0.3) (y . 0.5)))
    (2 . ((plane . logical) (type . within) (x . 0.5) (y . 0.5)))
    (3 . ((plane . existential) (type . within) (x . 0.7) (y . 0.5)))
    (4 . ((plane . physical) (type . within) (x . 0.7) (y . 0.3)))
    (5 . ((plane . physical-logical) (type . between) (x . 0.3) (y . 0.5)))
    (6 . ((plane . logical-existential) (type . between) (x . 0.7) (y . 0.5)))))

;; Generate cycle diagram data
(define (generate-cycle-diagram-data)
  (map (lambda (c)
         (let* ((num (cycle-number c))
                (pos (cdr (assoc num cycle-positions)))
                (plane-info (cdr (assoc 'plane pos)))
                (cycle-type (cdr (assoc 'type pos)))
                (x (cdr (assoc 'x pos)))
                (y (cdr (assoc 'y pos))))
           (list num 
                 (cycle-name c) 
                 (cycle-type c)
                 plane-info
                 cycle-type
                 x y)))
       six-cycles))

;;;============================================================================
;;; SYSTEM CLOSURE ANALYSIS
;;; The global logical closure of the system
;;;============================================================================

;; Check if system has operational closure
(define (has-operational-closure? viability-state)
  (let ((viability-level (assess-viability-level viability-state)))
    (or (eq? viability-level 'conscious)
        (eq? viability-level 'autonomous))))

;; The only external input: entropic drift
(define external-input
  '(external-input
    (name "Entropic Drift")
    (source "Physical flow of cosmic time")
    (nature "Fluctuating")
    (symbolization "The only arrow coming from outside the system")
    (significance "All other relations are internal to the viable system")))

;;;============================================================================
;;; CYCLE INTEGRATION WITH HELIX STAGES
;;; Mapping cycles to helix evolution stages
;;;============================================================================

;; Cycle emergence at helix stages
(define cycle-emergence-stages
  '((1 . 1)    ; Matter recycling emerges at stage 1
    (4 . 4)    ; Morphogenesis emerges at stage 4
    (2 . 5)    ; Homeostasis emerges at stage 5
    (5 . 8)    ; Autopoiesis emerges at stage 8
    (3 . 9)    ; Self-reference emerges at stage 9
    (6 . 11))) ; Autogenesis emerges at stage 11

;; Get cycles active at a given helix stage
(define (cycles-at-helix-stage stage-num)
  (filter (lambda (cycle-pair)
            (<= (cdr cycle-pair) stage-num))
          cycle-emergence-stages))

;;;============================================================================
;;; CYCLE SUMMARY TABLES
;;;============================================================================

;; Homogeneous cycles summary
(define homogeneous-summary
  '(summary
    (name "Homogeneous Cycles")
    (description "Connect terms of the same nature")
    (cycles
      ((1 "Matter recycling" "Physical plane" "Between positions x and y")
       (2 "Homeostatic loops" "Logical plane" "Input-output of black box")
       (3 "Self-referential loops" "Existential plane" "Object and its image")))))

;; Heterogeneous cycles summary
(define heterogeneous-summary
  '(summary
    (name "Heterogeneous Cycles")
    (description "Connect terms of different nature")
    (cycles
      ((4 "Morphogenetic loops" "Physical plane" "Between parameters p and q")
       (5 "Autopoietic loop" "Physical-Logical" "Machine and network")
       (6 "Autogenetic metaloop" "Logical-Existential" "Autopoiesis and identity")))))

;;;============================================================================
;;; EXPORT FUNCTIONS
;;;============================================================================

;; Get all cycles
(define (get-all-cycles)
  six-cycles)

;; Get cycle by number
(define (get-cycle-by-number num)
  (if (and (>= num 1) (<= num 6))
      (list-ref six-cycles (- num 1))
      #f))

;; Get homogeneous cycles
(define (get-homogeneous-cycles)
  homogeneous-cycles)

;; Get heterogeneous cycles
(define (get-heterogeneous-cycles)
  heterogeneous-cycles)

;; Create initial viability state (only matter recycling active)
(define (create-initial-viability-state)
  (make-viability-state
   (make-cycle-state 1 #t 0.5 0.5)    ; Matter recycling active
   (make-cycle-state 2 #f 0.0 0.0)    ; Homeostasis inactive
   (make-cycle-state 3 #f 0.0 0.0)    ; Self-reference inactive
   (make-cycle-state 4 #f 0.0 0.0)    ; Morphogenesis inactive
   (make-cycle-state 5 #f 0.0 0.0)    ; Autopoiesis inactive
   (make-cycle-state 6 #f 0.0 0.0)))  ; Autogenesis inactive

;; Get six cycles summary
(define (six-cycles-summary)
  '(six-cycles-of-viable-systems
    (total-cycles 6)
    (homogeneous 3)
    (heterogeneous 3)
    (key-principle "All relations are internal except entropic drift")
    (closure "Global logical closure of the system")
    (viability-levels (physical living conscious autonomous))))

;;; End of Six Cycles of Viable Systems Implementation
