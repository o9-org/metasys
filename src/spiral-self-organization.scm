;;; Spiral of Self-Organization - Executable Implementation
;;; Based on Eric Schwarz's Metamodel (1993)
;;;
;;; This module implements the four-phase spiral pattern describing
;;; the changes of non-isolated, non-linear, self-organizing systems
;;;
;;; The spiral has been successfully applied to interpret transformation
;;; processes in: astrophysics, evolutionary biology, ecology, anthropology,
;;; psychology, and cognitive sciences.

;;;============================================================================
;;; SPIRAL STATE MACHINE
;;; A system can be in one of 9 phases, with transitions governed by
;;; the principles of entropic drift and operational closure
;;;============================================================================

;; System state structure
(define (make-system-state phase level entropy complexity stability)
  (list 'system-state phase level entropy complexity stability))

(define (system-phase state) (list-ref state 1))
(define (system-level state) (list-ref state 2))
(define (system-entropy state) (list-ref state 3))
(define (system-complexity state) (list-ref state 4))
(define (system-stability state) (list-ref state 5))

;; Phase definitions with transition rules
(define spiral-phases
  '((1 . ((name . "Stability")
          (level . "N")
          (entropy-trend . "stable")
          (next-phases . (2))
          (condition . "equilibrium maintained")))
    
    (2 . ((name . "Tropic Drift")
          (level . "N")
          (entropy-trend . "increasing")
          (next-phases . (3))
          (condition . "spontaneous drift begins")))
    
    (3 . ((name . "Tensions")
          (level . "N-i to N")
          (entropy-trend . "increasing")
          (next-phases . (4))
          (condition . "gradients form between levels")))
    
    (4 . ((name . "Instability")
          (level . "N")
          (entropy-trend . "critical")
          (next-phases . (5))
          (condition . "non-linear conditions appear")))
    
    (5 . ((name . "Fluctuations")
          (level . "N")
          (entropy-trend . "chaotic")
          (next-phases . (6))
          (condition . "random events, internal or external noise")))
    
    (6 . ((name . "Bifurcation")
          (level . "N")
          (entropy-trend . "critical")
          (next-phases . (7a 7b 7c))
          (condition . "amplification of fluctuations, causality break")))
    
    (7a . ((name . "Destructuration")
           (level . "N-1")
           (entropy-trend . "maximum")
           (next-phases . ())
           (condition . "regression, extinction")))
    
    (7b . ((name . "Type 1 Change")
           (level . "N")
           (entropy-trend . "decreasing")
           (next-phases . (1))
           (condition . "return to previous state")))
    
    (7c . ((name . "Type 2 Change")
           (level . "N")
           (entropy-trend . "reorganizing")
           (next-phases . (8))
           (condition . "positive feedback initiates morphogenesis")))
    
    (8 . ((name . "Selection/Metamorphosis")
          (level . "N to N+1")
          (entropy-trend . "decreasing")
          (next-phases . (9))
          (condition . "auto-organization by differentiation-integration")))
    
    (9 . ((name . "New Stability")
          (level . "N+1")
          (entropy-trend . "stable")
          (next-phases . (2))
          (condition . "dynamical stability at higher level")))))

;; Get phase info
(define (get-phase-info phase-id)
  (let ((phase-pair (assoc phase-id spiral-phases)))
    (if phase-pair
        (cdr phase-pair)
        #f)))

;; Get phase name
(define (get-phase-name phase-id)
  (let ((info (get-phase-info phase-id)))
    (if info
        (cdr (assoc 'name info))
        "Unknown")))

;;;============================================================================
;;; TRANSITION FUNCTIONS
;;; Rules governing movement between phases
;;;============================================================================

;; Entropy threshold for phase transitions
(define entropy-thresholds
  '((stability-to-drift . 0.3)
    (drift-to-tensions . 0.5)
    (tensions-to-instability . 0.7)
    (instability-to-fluctuations . 0.8)
    (fluctuations-to-bifurcation . 0.9)))

;; Bifurcation probability distribution
;; Based on system's complexity and environmental conditions
(define (bifurcation-outcome complexity resilience random-factor)
  (let* ((destruction-threshold 0.2)
         (type1-threshold 0.5)
         (adjusted-random (+ random-factor (* 0.1 complexity) (* 0.1 resilience))))
    (cond
      ((< adjusted-random destruction-threshold) '7a)  ; Destructuration
      ((< adjusted-random type1-threshold) '7b)        ; Type 1 Change
      (else '7c))))                                     ; Type 2 Change

;; Phase transition logic
(define (compute-next-phase current-phase entropy complexity resilience random-factor)
  (case current-phase
    ((1) (if (> entropy 0.3) 2 1))
    ((2) (if (> entropy 0.5) 3 2))
    ((3) (if (> entropy 0.7) 4 3))
    ((4) (if (> entropy 0.8) 5 4))
    ((5) (if (> entropy 0.9) 6 5))
    ((6) (bifurcation-outcome complexity resilience random-factor))
    ((7a) '7a)  ; Terminal state
    ((7b) 1)    ; Return to stability
    ((7c) 8)    ; Proceed to metamorphosis
    ((8) 9)     ; Proceed to new stability
    ((9) (if (> entropy 0.3) 2 9))  ; New cycle begins
    (else current-phase)))

;;;============================================================================
;;; SPIRAL DYNAMICS SIMULATION
;;; Simulate the evolution of a system through the spiral
;;;============================================================================

;; Entropy evolution function
;; Models the spontaneous increase of entropy (entropic drift)
(define (evolve-entropy current-entropy phase drift-rate)
  (case phase
    ((1) (+ current-entropy (* drift-rate 0.1)))  ; Slow drift in stability
    ((2) (+ current-entropy (* drift-rate 0.3)))  ; Accelerating drift
    ((3) (+ current-entropy (* drift-rate 0.2)))  ; Tension building
    ((4) (+ current-entropy (* drift-rate 0.15))) ; Approaching critical
    ((5) (+ current-entropy (* drift-rate 0.1)))  ; Fluctuating
    ((6) current-entropy)                          ; Bifurcation point
    ((7a) 1.0)                                     ; Maximum entropy
    ((7b) (* current-entropy 0.5))                 ; Entropy reduction
    ((7c) (* current-entropy 0.7))                 ; Partial reduction
    ((8) (* current-entropy 0.4))                  ; Significant reduction
    ((9) (* current-entropy 0.2))                  ; New low entropy state
    (else current-entropy)))

;; Complexity evolution function
;; Models the emergence of complexity through self-organization
(define (evolve-complexity current-complexity phase)
  (case phase
    ((1) current-complexity)                       ; Stable complexity
    ((2) current-complexity)                       ; No change during drift
    ((3) (+ current-complexity 0.05))              ; Slight increase
    ((4) (+ current-complexity 0.1))               ; Increasing
    ((5) (+ current-complexity 0.05))              ; Fluctuating
    ((6) current-complexity)                       ; Bifurcation point
    ((7a) (* current-complexity 0.3))              ; Complexity collapse
    ((7b) current-complexity)                      ; Maintained
    ((7c) (+ current-complexity 0.3))              ; Significant increase
    ((8) (+ current-complexity 0.5))               ; Major increase
    ((9) current-complexity)                       ; Stable at new level
    (else current-complexity)))

;; Level evolution function
(define (evolve-level current-level phase)
  (case phase
    ((7a) (- current-level 1))  ; Regression
    ((8) current-level)          ; Transitioning
    ((9) (+ current-level 1))    ; New level achieved
    (else current-level)))

;; Single step simulation
(define (spiral-step state drift-rate random-factor)
  (let* ((phase (system-phase state))
         (level (system-level state))
         (entropy (system-entropy state))
         (complexity (system-complexity state))
         (stability (system-stability state))
         
         ;; Evolve state variables
         (new-entropy (evolve-entropy entropy phase drift-rate))
         (new-complexity (evolve-complexity complexity phase))
         (new-level (evolve-level level phase))
         
         ;; Compute next phase
         (resilience (/ complexity (+ 1 entropy)))
         (next-phase (compute-next-phase phase new-entropy new-complexity resilience random-factor))
         
         ;; Update stability based on phase
         (new-stability (case next-phase
                          ((1 9) 1.0)
                          ((7a) 0.0)
                          (else (* stability 0.9)))))
    
    (make-system-state next-phase new-level new-entropy new-complexity new-stability)))

;;;============================================================================
;;; SPIRAL TRAJECTORY RECORDING
;;; Track the path of a system through the spiral
;;;============================================================================

;; Trajectory structure
(define (make-trajectory)
  '())

(define (add-to-trajectory trajectory state time)
  (cons (list time state) trajectory))

(define (trajectory-length trajectory)
  (length trajectory))

;; Run simulation for n steps
(define (run-spiral-simulation initial-state n-steps drift-rate)
  (let loop ((state initial-state)
             (step 0)
             (trajectory (make-trajectory)))
    (if (>= step n-steps)
        (reverse trajectory)
        (let* ((random-factor (/ (random 100) 100.0))
               (new-state (spiral-step state drift-rate random-factor))
               (new-trajectory (add-to-trajectory trajectory state step)))
          (loop new-state (+ step 1) new-trajectory)))))

;;;============================================================================
;;; SPIRAL PATTERN ANALYSIS
;;; Analyze trajectories for pattern recognition
;;;============================================================================

;; Count phase occurrences
(define (count-phase-occurrences trajectory phase-id)
  (let loop ((traj trajectory) (count 0))
    (if (null? traj)
        count
        (let* ((entry (car traj))
               (state (cadr entry))
               (current-phase (system-phase state)))
          (loop (cdr traj) 
                (if (equal? current-phase phase-id) (+ count 1) count))))))

;; Detect spiral completion (reaching phase 9)
(define (spiral-completed? trajectory)
  (let loop ((traj trajectory))
    (if (null? traj)
        #f
        (let* ((entry (car traj))
               (state (cadr entry))
               (phase (system-phase state)))
          (if (equal? phase 9)
              #t
              (loop (cdr traj)))))))

;; Count full spiral cycles
(define (count-spiral-cycles trajectory)
  (let loop ((traj trajectory) (cycles 0) (last-phase #f))
    (if (null? traj)
        cycles
        (let* ((entry (car traj))
               (state (cadr entry))
               (phase (system-phase state)))
          (loop (cdr traj)
                (if (and (equal? phase 9) (not (equal? last-phase 9)))
                    (+ cycles 1)
                    cycles)
                phase)))))

;; Detect destructuration events
(define (count-destructuration-events trajectory)
  (count-phase-occurrences trajectory '7a))

;; Detect type 1 changes (regression to previous state)
(define (count-type1-changes trajectory)
  (count-phase-occurrences trajectory '7b))

;; Detect type 2 changes (metamorphosis)
(define (count-type2-changes trajectory)
  (count-phase-occurrences trajectory '7c))

;;;============================================================================
;;; SPIRAL VISUALIZATION DATA
;;; Generate data for visualization
;;;============================================================================

;; Phase coordinates on spiral (for 2D visualization)
;; Spiral is represented as a circle with phases at specific angles
(define (phase-to-angle phase-id)
  (case phase-id
    ((1) 0)      ; Top - Stability
    ((2) 45)     ; Tropic Drift
    ((3) 90)     ; Tensions (right)
    ((4) 135)    ; Instability
    ((5) 180)    ; Fluctuations (bottom)
    ((6) 225)    ; Bifurcation
    ((7a 7b 7c) 270)  ; Outcomes (left)
    ((8) 315)    ; Selection
    ((9) 360)    ; New Stability (back to top, higher level)
    (else 0)))

;; Generate spiral coordinates for a trajectory
(define (trajectory-to-coordinates trajectory)
  (map (lambda (entry)
         (let* ((time (car entry))
                (state (cadr entry))
                (phase (system-phase state))
                (level (system-level state))
                (angle (phase-to-angle phase))
                (radius (+ 1 (* 0.5 level))))  ; Radius increases with level
           (list time phase level angle radius)))
       trajectory))

;;;============================================================================
;;; SPIRAL APPLICATIONS
;;; Domain-specific interpretations of the spiral
;;;============================================================================

;; Astrophysics application
(define spiral-application-astrophysics
  '(application
    (domain "Astrophysics")
    (interpretation
      (stability "Vacuum state")
      (tropic-drift "Quantum fluctuations")
      (tensions "Energy gradients")
      (instability "Critical density")
      (fluctuations "Vacuum fluctuation")
      (bifurcation "Big Bang singularity")
      (metamorphosis "Energy-matter creation")
      (new-stability "Space-time auto-production"))))

;; Evolutionary Biology application
(define spiral-application-biology
  '(application
    (domain "Evolutionary Biology")
    (interpretation
      (stability "Species equilibrium")
      (tropic-drift "Environmental pressure")
      (tensions "Selection pressure")
      (instability "Population stress")
      (fluctuations "Genetic mutations")
      (bifurcation "Speciation event")
      (metamorphosis "Adaptive radiation")
      (new-stability "New species establishment"))))

;; Ecology application
(define spiral-application-ecology
  '(application
    (domain "Ecology")
    (interpretation
      (stability "Ecosystem equilibrium")
      (tropic-drift "Climatic drift")
      (tensions "Resource competition")
      (instability "Ecosystem stress")
      (fluctuations "Environmental perturbations")
      (bifurcation "Ecological crisis")
      (metamorphosis "Succession")
      (new-stability "New ecosystem state"))))

;; Psychology application
(define spiral-application-psychology
  '(application
    (domain "Psychology")
    (interpretation
      (stability "Psychological equilibrium")
      (tropic-drift "Life challenges")
      (tensions "Cognitive dissonance")
      (instability "Crisis state")
      (fluctuations "Emotional turbulence")
      (bifurcation "Breakdown/breakthrough")
      (metamorphosis "Personal transformation")
      (new-stability "New identity integration"))))

;; Cognitive Sciences application
(define spiral-application-cognitive
  '(application
    (domain "Cognitive Sciences")
    (interpretation
      (stability "Paradigm stability")
      (tropic-drift "Anomaly accumulation")
      (tensions "Theoretical tensions")
      (instability "Paradigm crisis")
      (fluctuations "Revolutionary ideas")
      (bifurcation "Paradigm shift")
      (metamorphosis "Scientific revolution")
      (new-stability "New paradigm establishment"))))

;; All applications
(define spiral-applications
  (list spiral-application-astrophysics
        spiral-application-biology
        spiral-application-ecology
        spiral-application-psychology
        spiral-application-cognitive))

;;;============================================================================
;;; EXPORT FUNCTIONS
;;;============================================================================

;; Create initial system state
(define (create-initial-system level)
  (make-system-state 1 level 0.1 0.5 1.0))

;; Get spiral summary
(define (spiral-summary)
  '(spiral-of-self-organization
    (phases 9)
    (core-phases 4)
    (bifurcation-branches 3)
    (key-principle "Entropic drift and operational closure are mutually causated")
    (pattern-type "Recurrent four-phase cycle")
    (outcome "Evolution toward complexity and autonomy through multiple turns")))

;;; End of Spiral of Self-Organization Implementation
