;;; Schwarz Metamodel for Viable Natural Systems
;;; Based on Eric Schwarz (1993) - A Meta-Model to Interpret the Emergence,
;;; Evolution and Functioning of Viable Natural Systems
;;; 
;;; This implementation captures the three core patterns:
;;; 1. The Spiral of Self-Organization (four recurrent phases)
;;; 2. The Helix of Evolution (morphogenesis leading to complexity)
;;; 3. The Six Cycles of Viable Systems
;;;
;;; Author: Schwarz Metamodel Implementation
;;; License: MIT

;;;============================================================================
;;; SECTION 0: FOUNDING BELIEFS
;;; Three presuppositions that precede the construction of the model
;;;============================================================================

;; Principle of Pertinence (Idoneity)
;; "If I act, there is something in front of me, an object"
;; Between realism ("There is something out there") and idealism ("Reality is ideas")
(define founding-belief-pertinence
  '(belief
    (name "Principle of Pertinence")
    (alias "Principle of Idoneity")
    (statement "If I act, there is something in front of me, an object")
    (position "Between realism and idealism")
    (implication "There is something that resists action")))

;; Principle of Coherence (Intelligibility)
;; "Not anything is possible. There are rules, or relations."
(define founding-belief-coherence
  '(belief
    (name "Principle of Coherence")
    (alias "Principle of Intelligibility")
    (statement "Not anything is possible. There are rules, or relations.")
    (implication "Constraints of necessity, like non-contradiction")
    (note "Existence of laws does not imply determinism - chance can also be ruled by laws")))

;; Principle of Unity (Wholeness)
;; "Deep below (or above!) the vast diversity of sensible phenomena, there is some common thing"
(define founding-belief-unity
  '(belief
    (name "Principle of Unity")
    (alias "Principle of Wholeness")
    (statement "Deep below the vast diversity of sensible phenomena, there is some common thing and some common rule")
    (implication "Ultimate categories: object category and relation category")
    (emergence "Wholeness emerging from objects in relation - systems or wholes")))

;;;============================================================================
;;; SECTION 1: PRIMAL CATEGORIES - METAPHYSICS
;;; Three ontological self-referential primitives: CHAOS, COSMOS, PHYSIS
;;;============================================================================

;; CHAOS - The ultimate concept that includes all others
(define ontological-primitive-chaos
  '(primitive
    (name "CHAOS")
    (type "ontological")
    (description "The ultimate concept that includes all others")
    (nature "A name for the un-namable")
    (being "Indistinct being and not being, yet containing the images of primitives ONE, TWO, and IDENTITY")
    (content "At this ultimate level, there is nothing: no principle, no entity, no rule, no purpose, no transcendence")
    (boundary "If there was something outside, it would be inside")))

;; ONE - Unity of wholeness, root of being, root of object
(define primitive-one
  '(primitive
    (name "ONE")
    (type "primordial")
    (description "Unity of wholeness, unity of substance")
    (role "Root of being, root of object")))

;; TWO - Non-separable dyad, root of difference and relation
(define primitive-two
  '(primitive
    (name "TWO")
    (type "primordial")
    (description "Non-separable dyad - positive and negative")
    (role "Root of the difference and of the relation")
    (examples "Yin and yang, Gaia and Ouranos, Eros")))

;; IDENTITY - The whole emerging from objects in relation
(define primitive-identity
  '(primitive
    (name "IDENTITY")
    (type "primordial")
    (description "The whole emerging from objects in relation")
    (role "What emerges from 'one' and 'non-separable two'")))

;; COSMOS - What is, chaos with order
(define ontological-primitive-cosmos
  '(primitive
    (name "COSMOS")
    (type "ontological")
    (description "The name for what is - chaos with order, with objects and relations")
    (asymmetry "Self-referential ontological asymmetry: What is, what is not, is not")
    (constraint "Constraint of existence - source of properties of manifested cosmos")
    (manifestation "What exists, the cosmos, not what does not exist")))

;; PHYSIS - Nature, the manifested cosmos in the flow of time
(define ontological-primitive-physis
  '(primitive
    (name "PHYSIS")
    (type "ontological")
    (description "Nature - the manifested cosmos in the flow of time")
    (features "Space and time, matter-energy, movements, life, consciousness")
    (source "Due to the constraint of existence")
    (purpose "The scientific enterprise consists in making intelligible the objects, relations and systems")))

;;;============================================================================
;;; SECTION 2: PRIMORDIAL CATEGORIES - PHYSICS
;;; Three ontological planes: Physical, Logical, Existential
;;;============================================================================

;; The three irreducible categories
(define primordial-categories
  '(categories
    (objects "Physical entities that cannot be reduced further")
    (relations "Logical connections that cannot be reduced to objects")
    (whole "Emergent totality from objects in relation")))

;; PHYSICAL PLANE (Energy-Matter)
(define plane-physical
  '(plane
    (name "Physical Plane")
    (alias "Plane of Energy")
    (domain "Energy-Matter")
    (content "All energy-matter stocks and fluxes")
    (examples
      (inorganic "particles, minerals, fluids")
      (living "plants, animals, species")
      (ecosystems "ecological systems")
      (artefacts "tools, machines, factories, cities, networks"))
    (category "OBJECTS")))

;; LOGICAL PLANE (Information)
(define plane-logical
  '(plane
    (name "Logical Plane")
    (alias "Plane of Information")
    (domain "Information")
    (content "Potential relations between terms")
    (examples
      (boolean "Non-random couples of states, parameters, tables of relations")
      (logical "Relations between terms, axioms")
      (mathematical "Arithmetic, algebraic equations, functions, forms")
      (linguistic "Linguistic relations, space, time, causal relations"))
    (category "RELATIONS")))

;; EXISTENTIAL PLANE (Whole)
(define plane-existential
  '(plane
    (name "Existential Plane")
    (alias "Plane of Totality")
    (domain "Whole")
    (content "Wholes emerging from relations between objects")
    (examples
      (identity "Individual, being")
      (teleonomy "Explicit and implicit purpose, finality, directionality")
      (system-environment "Hetero-reference, meaning")
      (self-reference "Consciousness"))
    (category "WHOLE")))

;; Complete three-plane structure
(define three-ontological-planes
  (list plane-physical plane-logical plane-existential))

;;;============================================================================
;;; SECTION 3: FUNDAMENTAL PRINCIPLES GOVERNING CHANGE
;;; Two basic principles at the root of dynamical behavior
;;;============================================================================

;; Principle 1: Entropic Drift (Physical World)
(define principle-entropic-drift
  '(principle
    (name "Entropic Drift")
    (domain "Physical World")
    (description "Universal trend toward the more probable")
    (formalization "Spontaneous increase of entropy of isolated systems")
    (manifestation "Erosion due to flow of time - wearing out, ageing, disorder, uniformity, death")
    (outcome "Anihilation of differences, return to chaos")))

;; Principle 2: Operational Closure (Relational World)
(define principle-operational-closure
  '(principle
    (name "Operational Closure")
    (domain "Relational World")
    (description "Existence of closed loops in the network of logical organization")
    (feature "Logical circularity")
    (types
      (self-stabilizing "Negative feedback loops")
      (self-organizing "Positive feedback loops"))
    (function "Resist the uniforming effect of entropic drift")
    (insight "Spontaneous and stochastic drift toward disorder and the emergence of order are mutually causated")))

;;;============================================================================
;;; SECTION 4: THE SPIRAL OF SELF-ORGANIZATION
;;; Four recurrent phases describing changes of non-isolated, non-linear,
;;; self-organizing systems
;;;============================================================================

;; Phase 1: Stability (at Level N)
(define spiral-phase-1-stability
  '(phase
    (number 1)
    (name "Stability")
    (level "N")
    (description "Initial stable state of the system")
    (characteristics "Dynamical equilibrium, homeostasis")))

;; Phase 2: Tropic Drift
(define spiral-phase-2-tropic-drift
  '(phase
    (number 2)
    (name "Tropic Drift")
    (description "Spontaneous drift of the system")
    (for-physical-systems
      (name "Entropic Drift")
      (effect "Increase of internal entropy or entropy of environment"))
    (for-complex-systems
      (name "Actualization of Potentialities")
      (effect "Drift away from equilibrium"))))

;; Phase 3: Tensions
(define spiral-phase-3-tensions
  '(phase
    (number 3)
    (name "Tensions")
    (description "Tropic drift gives rise to tensions")
    (manifestations "Force, pressure, gradient, need, stress, drive, threat")
    (location "At other levels (N-i) of the system or between system and environment")))

;; Phase 4: Instability
(define spiral-phase-4-instability
  '(phase
    (number 4)
    (name "Instability")
    (description "Increase of tensions, appearance of non-linear conditions")
    (state "State of instability")))

;; Phase 5: Fluctuations
(define spiral-phase-5-fluctuations
  '(phase
    (number 5)
    (name "Fluctuations")
    (description "Random events, internal or noise from outside")
    (nature "Alea - random, hazard")))

;; Phase 6: Bifurcation
(define spiral-phase-6-bifurcation
  '(phase
    (number 6)
    (name "Bifurcation")
    (description "Amplification of fluctuations")
    (mechanism "Break in strict causality sequence")
    (selection "Stochastic selection in the polarizing presence of tensions")
    (correlation "Correlations between tensions (the problem) and random fluctuations that are amplified")
    (outcome "Creation of novelty possible")
    (illusion "May generate a teleological illusion - anthropic principle")))

;; Phase 7: Three Possible Outcomes
(define spiral-phase-7-outcomes
  '(phase
    (number 7)
    (name "Bifurcation Outcomes")
    (branches
      (7a (name "Destructuration")
          (description "Desorganization, regression or extinction of the system"))
      (7b (name "Type 1 Change")
          (description "More of the same - small changes that bring back to previous state (Level N)")
          (reference "Watzlawick"))
      (7c (name "Type 2 Change")
          (description "New structures-organization initiated by non-linear condition")
          (mechanism "Positive feedback loop")
          (process "Morphogenesis or metamorphosis")
          (outcome "Auto-organization by differentiation-integration")))))

;; Phase 8: Selection Mechanism
(define spiral-phase-8-selection
  '(phase
    (number 8)
    (name "Selection Mechanism")
    (description "Multiple turns can bring complexity")
    (potential "May lead to autonomization")))

;; Phase 9: New Stability (at Level N+1)
(define spiral-phase-9-new-stability
  '(phase
    (number 9)
    (name "Dynamical Stability at Level N+1")
    (mechanisms
      (ecological "Matter recycling")
      (functional "Self-regulation")
      (existential "Self-reference"))))

;; Complete Spiral of Self-Organization
(define spiral-of-self-organization
  '(pattern
    (name "Spiral of Self-Organization")
    (type "Generic Pattern")
    (description "Four phases of changes of a non-isolated, non-linear, self-organizing system")
    (phases
      (stability . 1)
      (tropic-drift . 2)
      (tensions . 3)
      (instability . 4)
      (fluctuations . 5)
      (bifurcation . 6)
      (outcomes . 7)
      (selection . 8)
      (new-stability . 9))
    (applications
      (astrophysics "Vacuum fluctuation giving rise to energy-matter and space-time auto-production")
      (evolutionary-biology "Species emergence and diversification")
      (ecology "Formation of soil, neolithic revolution following post-glacial climatic drift")
      (anthropology "Initiation rites as means to transform state of consciousness")
      (psychology "Evolution of human being or organization through crises")
      (cognitive-sciences "Birth, maturity and death of knowledge systems: myths, scientific theories, paradigms"))))

;;;============================================================================
;;; SECTION 5: THE HELIX OF EVOLUTION
;;; Long-term evolution through complexification to autonomy
;;; Extension of flat spiral to three planes of reality
;;;============================================================================

;; Physical Plane Evolution (Stages 1-4)
(define helix-physical-plane
  '(plane-evolution
    (plane "Physical")
    (stages
      (1 (name "Non-isolation and Matter Cycles")
         (description "Initial emergence as dissipative structure"))
      (2 (name "Entropic Drift")
         (description "Internal or external energy dissipation")
         (effect "Decrease of differences, uniformisation")
         (manifestation "Ageing, degradation, wear"))
      (3 (name "Appearance of Feedback Loops")
         (description "Generators of differentiation"))
      (4 (name "Morphogenesis")
         (description "Creation of space-time forms")
         (mechanism "Integration and differentiation")))))

;; Logical Plane Evolution (Stages 5-8)
(define helix-logical-plane
  '(plane-evolution
    (plane "Logical")
    (stages
      (5 (name "Homeostasis")
         (description "Stability through self-regulation"))
      (6 (name "Information Drift")
         (description "Diffusion of information, increase of differences")
         (effect "Complexification")
         (mechanism "Aggregation of horizontal and vertical logical cycles")
         (outcome "Networks of symbiotic hypercycles and hierarchisation"))
      (7 (name "Appearance of Positive Logic Cycles")
         (description "Producers of their supporting producing processes"))
      (8 (name "Autopoiesis")
         (description "Creation of self-producing organisation")
         (emergence "Autoreference")
         (feature "Dialogue between physical machine and logical network")))))

;; Existential Plane Evolution (Stages 9-11)
(define helix-existential-plane
  '(plane-evolution
    (plane "Existential")
    (stages
      (9 (name "Self-Reference")
         (description "Autonomy through self-referential loops"))
      (10 (name "Referential Drift")
          (description "Intensification of self-reference, integration of differences")
          (effect "Identisation")
          (outcome "Creation of identity, emergence of consciousness"))
      (11 (name "Autogenesis")
          (description "Creation of entity producing its own rules of production")
          (nature "Self-referential ontogenesis")
          (state "Strictly autonomous - operational closure becomes true")
          (integration "Ultimate existing circularity that integrates all other ones")))))

;; Complete Helix of Evolution
(define helix-of-evolution
  '(pattern
    (name "Helix of Evolution")
    (type "Generic Scheme")
    (description "Long-term evolution of self-organizing systems through complexification to autonomy")
    (structure "Extension of flat spiral model to three planes of reality")
    (planes
      (physical "Space-time structures")
      (logical "Networks of relations")
      (existential "Emerging totality"))
    (assumption "Nature is lazy - uses same recipes across planes")
    (four-phases-per-plane
      (tropic-drift "Drift away from stability")
      (alea "Random fluctuation")
      (metamorphosis "Transformation through positive feedback")
      (stability "New stable state"))
    (stages (1 2 3 4 5 6 7 8 9 10 11))
    (trajectory "From physical emergence as dissipative structure to autonomy")))

;;;============================================================================
;;; SECTION 6: THE SIX CYCLES OF VIABLE SYSTEMS
;;; Three homogeneous + Three heterogeneous cycles
;;;============================================================================

;; Three Homogeneous Cycles (connect terms of same nature)

;; Cycle 1: Matter Recycling (Physical Plane)
(define cycle-1-matter-recycling
  '(cycle
    (number 1)
    (name "Matter Recycling")
    (type "Homogeneous")
    (plane "Physical")
    (description "Ecological recycling of matter")
    (mechanism "Matter moves alternatively from one point (x) to another point (y) in same space")
    (function "Cyclic exchanges of energy and matter - metabolism")
    (effect "Insuring dynamical stability of the organism")))

;; Cycle 2: Homeostatic Loop (Logical Plane)
(define cycle-2-homeostatic-loop
  '(cycle
    (number 2)
    (name "Homeostatic Loop")
    (type "Homogeneous")
    (plane "Logical")
    (description "Self-regulation connecting input and output of a black box")
    (mechanism "Negative feedback in relational space")
    (function "Complex organization of logical relations defining organism as functional unit")
    (components "Retroactive cycles and hypercycles")))

;; Cycle 3: Auto-referential Loop (Existential Plane)
(define cycle-3-autoreferential-loop
  '(cycle
    (number 3)
    (name "Auto-referential Loop")
    (type "Homogeneous")
    (plane "Existential")
    (description "Connecting an object (machine) and its image (abstract network) in totality space")
    (mechanism "Self-reference in totality space")
    (emergence "Existing being from dialogue between itself and its own image")
    (principle "The closer the image from the object, the closer the being to autonomy")))

;; Three Heterogeneous Cycles (connect terms of different nature)

;; Cycle 4: Morphogenetic Positive Feedback Loop
(define cycle-4-morphogenetic-loop
  '(cycle
    (number 4)
    (name "Morphogenetic Positive Feedback Loop")
    (type "Heterogeneous")
    (planes ("Physical" "Physical"))
    (description "Relating two different physical parameters (p and q)")
    (mechanism "Positive feedback loop between different physical variables")
    (function "Self-organizing positive feedback loops")
    (outcome "Morphogenesis - creation of space-time forms by integration-differentiation")))

;; Cycle 5: Autopoietic Loop
(define cycle-5-autopoietic-loop
  '(cycle
    (number 5)
    (name "Autopoietic Loop")
    (type "Heterogeneous")
    (planes ("Physical" "Logical"))
    (description "Connecting the two irreducible and inseparable worlds of physical objects and logical relations")
    (mechanism "Dialogue between physical machine and logical network")
    (function "Regeneration of logical network thanks to metabolic processes")
    (emergence "Autoreference")
    (significance "Pertinent logic of living systems")
    (production "Production of organism's concrete structures by organization of logical network")))

;; Cycle 6: Autogenetic Metaloop
(define cycle-6-autogenetic-metaloop
  '(cycle
    (number 6)
    (name "Autogenetic Metaloop")
    (type "Heterogeneous")
    (planes ("Logical" "Existential"))
    (description "Between autopoietic loop and totality plane")
    (mechanism "Metacoupling between identity emerging from autopoietic dialogue and the dialogue itself")
    (function "Influence of entity as whole on rules of its own production")
    (measure "Intensity of this dialogue measures degree of autonomy")
    (back-loop "Creation and regeneration of organic unit as existing whole")))

;; Summary Table: Triple Tropic Drift
(define triple-tropic-drift
  '(summary
    (name "Triple Tropic Drift")
    (drifts
      (1 (name "Entropic drift")
         (direction "toward uniformity")
         (stage 2))
      (2 (name "Information drift")
         (direction "toward complexity")
         (stage 6))
      (3 (name "Existential drift")
         (direction "toward existence")
         (stage 10)))))

;; Summary Table: Three Stabilizing Cycles
(define three-stabilizing-cycles
  '(summary
    (name "Three Stabilizing Cycles")
    (cycles
      (1 (name "Vortices: matter recycling, ecological cycles")
         (stage 1))
      (2 (name "Self-regulation: homeostasy")
         (stage 5))
      (3 (name "Existential self-reference: autonomy")
         (stage 9)))))

;; Summary Table: Three Creative Cycles
(define three-creative-cycles
  '(summary
    (name "Three Creative Cycles")
    (cycles
      (1 (name "Self-organization: morphogenesis")
         (stage 4))
      (2 (name "Self-production: autopoiesis")
         (stage 8))
      (3 (name "Self-creation: autogenesis")
         (stage 11)))))

;; Complete Six Cycles Structure
(define six-cycles-of-viable-systems
  '(pattern
    (name "Six Cycles of Viable Systems")
    (description "Interplay of cycles characterizing viable systems at final stage of helix evolution")
    (structure
      (homogeneous-cycles
        (1 "Matter recycling - between positions x and y within physical plane")
        (2 "Homeostatic loops - in logical plane")
        (3 "Self-referential loops - in totality plane"))
      (heterogeneous-cycles
        (4 "Morphogenetic self-organizing positive feedback loops - between physical parameters p and q")
        (5 "Autopoietic loop - between physical plane and logical plane")
        (6 "Autogenetic metaloop - between autopoietic loop and totality plane")))
    (closure "Global logical closure of system - all relations internal")
    (external-input "Only arrow from outside symbolizes fluctuating entropic drift - physical flow of cosmic time")))

;;;============================================================================
;;; SECTION 7: CONCLUSIONS - DUAL-TERNARY LOGIC
;;;============================================================================

(define metamodel-conclusions
  '(conclusions
    (foundation "Not monist materialistic ontology, not binary either-or logic")
    (logic "Dual-ternary logic")
    (reality "A whole emerging from ontological dialogue between two irreducible and non-separable entities: objects and relations")
    (abstraction "Considerable simplification in interpretation of natural phenomena")
    (pattern "Unique, coherent, self-referential conceptual pattern")
    (purpose "Not to make predictions, but to make sense of wide range of natural events")
    (applications
      (1 "Interpretation of society or civilization")
      (2 "Interpretation of nature of consciousness"))
    (convergences "Striking convergences with David Bohm's Undivided Universe")
    (future "Strong pressures will develop for more holistic concepts and experiences")
    (project "Principia Cybernetica Project as example")))

;;;============================================================================
;;; SECTION 8: UTILITY FUNCTIONS
;;;============================================================================

;; Get all phases of the spiral
(define (get-spiral-phases)
  (list spiral-phase-1-stability
        spiral-phase-2-tropic-drift
        spiral-phase-3-tensions
        spiral-phase-4-instability
        spiral-phase-5-fluctuations
        spiral-phase-6-bifurcation
        spiral-phase-7-outcomes
        spiral-phase-8-selection
        spiral-phase-9-new-stability))

;; Get all planes
(define (get-ontological-planes)
  three-ontological-planes)

;; Get all cycles
(define (get-six-cycles)
  (list cycle-1-matter-recycling
        cycle-2-homeostatic-loop
        cycle-3-autoreferential-loop
        cycle-4-morphogenetic-loop
        cycle-5-autopoietic-loop
        cycle-6-autogenetic-metaloop))

;; Get homogeneous cycles
(define (get-homogeneous-cycles)
  (list cycle-1-matter-recycling
        cycle-2-homeostatic-loop
        cycle-3-autoreferential-loop))

;; Get heterogeneous cycles
(define (get-heterogeneous-cycles)
  (list cycle-4-morphogenetic-loop
        cycle-5-autopoietic-loop
        cycle-6-autogenetic-metaloop))

;; Get helix stages by plane
(define (get-helix-by-plane plane-name)
  (cond
    ((equal? plane-name "Physical") helix-physical-plane)
    ((equal? plane-name "Logical") helix-logical-plane)
    ((equal? plane-name "Existential") helix-existential-plane)
    (else #f)))

;; Get founding beliefs
(define (get-founding-beliefs)
  (list founding-belief-pertinence
        founding-belief-coherence
        founding-belief-unity))

;; Get ontological primitives
(define (get-ontological-primitives)
  (list ontological-primitive-chaos
        primitive-one
        primitive-two
        primitive-identity
        ontological-primitive-cosmos
        ontological-primitive-physis))

;; Get fundamental principles
(define (get-fundamental-principles)
  (list principle-entropic-drift
        principle-operational-closure))

;;;============================================================================
;;; SECTION 9: METAMODEL INTEGRATION
;;; Complete metamodel structure
;;;============================================================================

(define schwarz-metamodel
  '(metamodel
    (name "Schwarz Metamodel for Viable Natural Systems")
    (author "Eric Schwarz")
    (institution "Centre interfacultaire d'études systémiques, Université de Neuchâtel")
    (year 1993)
    (purpose "Interpret the emergence, evolution and functioning of viable natural systems")
    
    (epistemology
      (type "Holistic systemic epistemology")
      (categories "Objects, Relations, Whole")
      (non-separability "System is non-separable entity of objects in relations"))
    
    (components
      (founding-beliefs 3)
      (ontological-primitives 6)
      (ontological-planes 3)
      (fundamental-principles 2)
      (spiral-phases 9)
      (helix-stages 11)
      (viable-cycles 6))
    
    (patterns
      (spiral "Spiral of Self-Organization - four recurrent phases")
      (helix "Helix of Evolution - morphogenesis leading to complexity")
      (cycles "Six Cycles of Viable Systems"))
    
    (key-insight "Geometrical patterns are more pertinent means to represent problematics, convey information and induce meaning than differential equations")))

;;; End of Schwarz Metamodel Implementation
