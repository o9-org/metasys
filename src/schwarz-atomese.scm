;;; Schwarz Metamodel - OpenCog Atomese Representation
;;; Hypergraph knowledge representation for cognitive architecture integration
;;;
;;; This module provides the metamodel in OpenCog Atomese format for
;;; integration with cognitive inference engines and tensor thread fibers.

;;;============================================================================
;;; ONTOLOGICAL PRIMITIVES
;;;============================================================================

;; CHAOS - Ultimate concept
(ConceptNode "Schwarz-CHAOS")

(EvaluationLink
  (PredicateNode "has-description")
  (ListLink
    (ConceptNode "Schwarz-CHAOS")
    (ConceptNode "The ultimate concept that includes all others - a name for the un-namable")))

(EvaluationLink
  (PredicateNode "ontological-level")
  (ListLink
    (ConceptNode "Schwarz-CHAOS")
    (ConceptNode "ultimate")))

;; COSMOS - What is
(ConceptNode "Schwarz-COSMOS")

(EvaluationLink
  (PredicateNode "has-description")
  (ListLink
    (ConceptNode "Schwarz-COSMOS")
    (ConceptNode "What is - chaos with order, with objects and relations")))

(EvaluationLink
  (PredicateNode "ontological-level")
  (ListLink
    (ConceptNode "Schwarz-COSMOS")
    (ConceptNode "manifested")))

(InheritanceLink
  (ConceptNode "Schwarz-COSMOS")
  (ConceptNode "Schwarz-CHAOS"))

;; PHYSIS - Nature
(ConceptNode "Schwarz-PHYSIS")

(EvaluationLink
  (PredicateNode "has-description")
  (ListLink
    (ConceptNode "Schwarz-PHYSIS")
    (ConceptNode "Nature - the manifested cosmos in the flow of time")))

(InheritanceLink
  (ConceptNode "Schwarz-PHYSIS")
  (ConceptNode "Schwarz-COSMOS"))

;;;============================================================================
;;; THREE ONTOLOGICAL PLANES
;;;============================================================================

;; Physical Plane
(ConceptNode "Plane-Physical")

(EvaluationLink
  (PredicateNode "has-domain")
  (ListLink
    (ConceptNode "Plane-Physical")
    (ConceptNode "Energy-Matter")))

(EvaluationLink
  (PredicateNode "has-category")
  (ListLink
    (ConceptNode "Plane-Physical")
    (ConceptNode "OBJECTS")))

;; Logical Plane
(ConceptNode "Plane-Logical")

(EvaluationLink
  (PredicateNode "has-domain")
  (ListLink
    (ConceptNode "Plane-Logical")
    (ConceptNode "Information")))

(EvaluationLink
  (PredicateNode "has-category")
  (ListLink
    (ConceptNode "Plane-Logical")
    (ConceptNode "RELATIONS")))

;; Existential Plane
(ConceptNode "Plane-Existential")

(EvaluationLink
  (PredicateNode "has-domain")
  (ListLink
    (ConceptNode "Plane-Existential")
    (ConceptNode "Totality")))

(EvaluationLink
  (PredicateNode "has-category")
  (ListLink
    (ConceptNode "Plane-Existential")
    (ConceptNode "WHOLE")))

;; Plane hierarchy
(OrderedLink
  (ConceptNode "Plane-Physical")
  (ConceptNode "Plane-Logical")
  (ConceptNode "Plane-Existential"))

;;;============================================================================
;;; FUNDAMENTAL PRINCIPLES
;;;============================================================================

;; Entropic Drift
(ConceptNode "Principle-EntropicDrift")

(EvaluationLink
  (PredicateNode "has-domain")
  (ListLink
    (ConceptNode "Principle-EntropicDrift")
    (ConceptNode "Physical World")))

(EvaluationLink
  (PredicateNode "has-description")
  (ListLink
    (ConceptNode "Principle-EntropicDrift")
    (ConceptNode "Universal trend toward the more probable - spontaneous increase of entropy")))

(EvaluationLink
  (PredicateNode "has-manifestation")
  (ListLink
    (ConceptNode "Principle-EntropicDrift")
    (ConceptNode "Wearing out, ageing, disorder, uniformity, death")))

;; Operational Closure
(ConceptNode "Principle-OperationalClosure")

(EvaluationLink
  (PredicateNode "has-domain")
  (ListLink
    (ConceptNode "Principle-OperationalClosure")
    (ConceptNode "Relational World")))

(EvaluationLink
  (PredicateNode "has-description")
  (ListLink
    (ConceptNode "Principle-OperationalClosure")
    (ConceptNode "Existence of closed loops in the network of logical organization")))

;; Mutual causation relationship
(EvaluationLink
  (PredicateNode "mutually-causated")
  (ListLink
    (ConceptNode "Principle-EntropicDrift")
    (ConceptNode "Principle-OperationalClosure")))

;;;============================================================================
;;; SPIRAL OF SELF-ORGANIZATION - PHASES
;;;============================================================================

(ConceptNode "Pattern-Spiral")

(EvaluationLink
  (PredicateNode "has-name")
  (ListLink
    (ConceptNode "Pattern-Spiral")
    (ConceptNode "Spiral of Self-Organization")))

;; Phase 1: Stability
(ConceptNode "Spiral-Phase-1")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-1") (ConceptNode "Stability")))
(EvaluationLink
  (PredicateNode "at-level")
  (ListLink (ConceptNode "Spiral-Phase-1") (ConceptNode "N")))
(MemberLink (ConceptNode "Spiral-Phase-1") (ConceptNode "Pattern-Spiral"))

;; Phase 2: Tropic Drift
(ConceptNode "Spiral-Phase-2")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-2") (ConceptNode "Tropic Drift")))
(MemberLink (ConceptNode "Spiral-Phase-2") (ConceptNode "Pattern-Spiral"))

;; Phase 3: Tensions
(ConceptNode "Spiral-Phase-3")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-3") (ConceptNode "Tensions")))
(MemberLink (ConceptNode "Spiral-Phase-3") (ConceptNode "Pattern-Spiral"))

;; Phase 4: Instability
(ConceptNode "Spiral-Phase-4")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-4") (ConceptNode "Instability")))
(MemberLink (ConceptNode "Spiral-Phase-4") (ConceptNode "Pattern-Spiral"))

;; Phase 5: Fluctuations
(ConceptNode "Spiral-Phase-5")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-5") (ConceptNode "Fluctuations")))
(EvaluationLink
  (PredicateNode "has-alias")
  (ListLink (ConceptNode "Spiral-Phase-5") (ConceptNode "ALEA")))
(MemberLink (ConceptNode "Spiral-Phase-5") (ConceptNode "Pattern-Spiral"))

;; Phase 6: Bifurcation
(ConceptNode "Spiral-Phase-6")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-6") (ConceptNode "Bifurcation")))
(EvaluationLink
  (PredicateNode "has-property")
  (ListLink (ConceptNode "Spiral-Phase-6") (ConceptNode "Causality Break")))
(MemberLink (ConceptNode "Spiral-Phase-6") (ConceptNode "Pattern-Spiral"))

;; Phase 7a: Destructuration
(ConceptNode "Spiral-Phase-7a")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-7a") (ConceptNode "Destructuration")))
(EvaluationLink
  (PredicateNode "outcome-type")
  (ListLink (ConceptNode "Spiral-Phase-7a") (ConceptNode "Regression")))
(MemberLink (ConceptNode "Spiral-Phase-7a") (ConceptNode "Pattern-Spiral"))

;; Phase 7b: Type 1 Change
(ConceptNode "Spiral-Phase-7b")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-7b") (ConceptNode "Type 1 Change")))
(EvaluationLink
  (PredicateNode "outcome-type")
  (ListLink (ConceptNode "Spiral-Phase-7b") (ConceptNode "Return to Previous")))
(MemberLink (ConceptNode "Spiral-Phase-7b") (ConceptNode "Pattern-Spiral"))

;; Phase 7c: Type 2 Change
(ConceptNode "Spiral-Phase-7c")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-7c") (ConceptNode "Type 2 Change")))
(EvaluationLink
  (PredicateNode "outcome-type")
  (ListLink (ConceptNode "Spiral-Phase-7c") (ConceptNode "Metamorphosis")))
(MemberLink (ConceptNode "Spiral-Phase-7c") (ConceptNode "Pattern-Spiral"))

;; Phase 8: Selection
(ConceptNode "Spiral-Phase-8")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-8") (ConceptNode "Selection")))
(MemberLink (ConceptNode "Spiral-Phase-8") (ConceptNode "Pattern-Spiral"))

;; Phase 9: New Stability
(ConceptNode "Spiral-Phase-9")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Spiral-Phase-9") (ConceptNode "New Stability")))
(EvaluationLink
  (PredicateNode "at-level")
  (ListLink (ConceptNode "Spiral-Phase-9") (ConceptNode "N+1")))
(MemberLink (ConceptNode "Spiral-Phase-9") (ConceptNode "Pattern-Spiral"))

;; Phase transitions
(OrderedLink
  (ConceptNode "Spiral-Phase-1")
  (ConceptNode "Spiral-Phase-2")
  (ConceptNode "Spiral-Phase-3")
  (ConceptNode "Spiral-Phase-4")
  (ConceptNode "Spiral-Phase-5")
  (ConceptNode "Spiral-Phase-6"))

;; Bifurcation branches
(EvaluationLink
  (PredicateNode "bifurcates-to")
  (ListLink
    (ConceptNode "Spiral-Phase-6")
    (SetLink
      (ConceptNode "Spiral-Phase-7a")
      (ConceptNode "Spiral-Phase-7b")
      (ConceptNode "Spiral-Phase-7c"))))

;;;============================================================================
;;; HELIX OF EVOLUTION - STAGES
;;;============================================================================

(ConceptNode "Pattern-Helix")

(EvaluationLink
  (PredicateNode "has-name")
  (ListLink
    (ConceptNode "Pattern-Helix")
    (ConceptNode "Helix of Evolution")))

;; Physical Plane Stages (1-4)
(ConceptNode "Helix-Stage-1")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-1") (ConceptNode "Non-Isolation and Matter Cycles")))
(MemberLink (ConceptNode "Helix-Stage-1") (ConceptNode "Plane-Physical"))
(MemberLink (ConceptNode "Helix-Stage-1") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-2")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-2") (ConceptNode "Entropic Drift")))
(MemberLink (ConceptNode "Helix-Stage-2") (ConceptNode "Plane-Physical"))
(MemberLink (ConceptNode "Helix-Stage-2") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-3")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-3") (ConceptNode "Appearance of Feedback Loops")))
(MemberLink (ConceptNode "Helix-Stage-3") (ConceptNode "Plane-Physical"))
(MemberLink (ConceptNode "Helix-Stage-3") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-4")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-4") (ConceptNode "Morphogenesis")))
(EvaluationLink
  (PredicateNode "is-creative-cycle")
  (ListLink (ConceptNode "Helix-Stage-4") (ConceptNode "Self-Organization")))
(MemberLink (ConceptNode "Helix-Stage-4") (ConceptNode "Plane-Physical"))
(MemberLink (ConceptNode "Helix-Stage-4") (ConceptNode "Pattern-Helix"))

;; Logical Plane Stages (5-8)
(ConceptNode "Helix-Stage-5")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-5") (ConceptNode "Homeostasis")))
(EvaluationLink
  (PredicateNode "is-stabilizing-cycle")
  (ListLink (ConceptNode "Helix-Stage-5") (ConceptNode "Self-Regulation")))
(MemberLink (ConceptNode "Helix-Stage-5") (ConceptNode "Plane-Logical"))
(MemberLink (ConceptNode "Helix-Stage-5") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-6")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-6") (ConceptNode "Information Drift")))
(MemberLink (ConceptNode "Helix-Stage-6") (ConceptNode "Plane-Logical"))
(MemberLink (ConceptNode "Helix-Stage-6") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-7")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-7") (ConceptNode "Positive Logic Cycles")))
(MemberLink (ConceptNode "Helix-Stage-7") (ConceptNode "Plane-Logical"))
(MemberLink (ConceptNode "Helix-Stage-7") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-8")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-8") (ConceptNode "Autopoiesis")))
(EvaluationLink
  (PredicateNode "is-creative-cycle")
  (ListLink (ConceptNode "Helix-Stage-8") (ConceptNode "Self-Production")))
(EvaluationLink
  (PredicateNode "emergence")
  (ListLink (ConceptNode "Helix-Stage-8") (ConceptNode "Autoreference")))
(MemberLink (ConceptNode "Helix-Stage-8") (ConceptNode "Plane-Logical"))
(MemberLink (ConceptNode "Helix-Stage-8") (ConceptNode "Pattern-Helix"))

;; Existential Plane Stages (9-11)
(ConceptNode "Helix-Stage-9")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-9") (ConceptNode "Self-Reference")))
(EvaluationLink
  (PredicateNode "is-stabilizing-cycle")
  (ListLink (ConceptNode "Helix-Stage-9") (ConceptNode "Autonomy")))
(MemberLink (ConceptNode "Helix-Stage-9") (ConceptNode "Plane-Existential"))
(MemberLink (ConceptNode "Helix-Stage-9") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-10")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-10") (ConceptNode "Referential Drift")))
(EvaluationLink
  (PredicateNode "leads-to")
  (ListLink (ConceptNode "Helix-Stage-10") (ConceptNode "Identisation")))
(MemberLink (ConceptNode "Helix-Stage-10") (ConceptNode "Plane-Existential"))
(MemberLink (ConceptNode "Helix-Stage-10") (ConceptNode "Pattern-Helix"))

(ConceptNode "Helix-Stage-11")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Helix-Stage-11") (ConceptNode "Autogenesis")))
(EvaluationLink
  (PredicateNode "is-creative-cycle")
  (ListLink (ConceptNode "Helix-Stage-11") (ConceptNode "Self-Creation")))
(EvaluationLink
  (PredicateNode "achieves")
  (ListLink (ConceptNode "Helix-Stage-11") (ConceptNode "Full Autonomy")))
(MemberLink (ConceptNode "Helix-Stage-11") (ConceptNode "Plane-Existential"))
(MemberLink (ConceptNode "Helix-Stage-11") (ConceptNode "Pattern-Helix"))

;; Helix stage sequence
(OrderedLink
  (ConceptNode "Helix-Stage-1")
  (ConceptNode "Helix-Stage-2")
  (ConceptNode "Helix-Stage-3")
  (ConceptNode "Helix-Stage-4")
  (ConceptNode "Helix-Stage-5")
  (ConceptNode "Helix-Stage-6")
  (ConceptNode "Helix-Stage-7")
  (ConceptNode "Helix-Stage-8")
  (ConceptNode "Helix-Stage-9")
  (ConceptNode "Helix-Stage-10")
  (ConceptNode "Helix-Stage-11"))

;; Plane transitions
(EvaluationLink
  (PredicateNode "plane-transition")
  (ListLink
    (ConceptNode "Helix-Stage-4")
    (ConceptNode "Helix-Stage-5")
    (ConceptNode "Physical-to-Logical")))

(EvaluationLink
  (PredicateNode "plane-transition")
  (ListLink
    (ConceptNode "Helix-Stage-8")
    (ConceptNode "Helix-Stage-9")
    (ConceptNode "Logical-to-Existential")))

;;;============================================================================
;;; SIX CYCLES OF VIABLE SYSTEMS
;;;============================================================================

(ConceptNode "Pattern-SixCycles")

(EvaluationLink
  (PredicateNode "has-name")
  (ListLink
    (ConceptNode "Pattern-SixCycles")
    (ConceptNode "Six Cycles of Viable Systems")))

;; Homogeneous Cycles
(ConceptNode "Cycle-1-MatterRecycling")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-1-MatterRecycling") (ConceptNode "Matter Recycling")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-1-MatterRecycling") (ConceptNode "Homogeneous")))
(EvaluationLink
  (PredicateNode "operates-in")
  (ListLink (ConceptNode "Cycle-1-MatterRecycling") (ConceptNode "Plane-Physical")))
(MemberLink (ConceptNode "Cycle-1-MatterRecycling") (ConceptNode "Pattern-SixCycles"))

(ConceptNode "Cycle-2-HomeostasisLoop")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-2-HomeostasisLoop") (ConceptNode "Homeostatic Loop")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-2-HomeostasisLoop") (ConceptNode "Homogeneous")))
(EvaluationLink
  (PredicateNode "operates-in")
  (ListLink (ConceptNode "Cycle-2-HomeostasisLoop") (ConceptNode "Plane-Logical")))
(MemberLink (ConceptNode "Cycle-2-HomeostasisLoop") (ConceptNode "Pattern-SixCycles"))

(ConceptNode "Cycle-3-AutoreferentialLoop")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-3-AutoreferentialLoop") (ConceptNode "Autoreferential Loop")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-3-AutoreferentialLoop") (ConceptNode "Homogeneous")))
(EvaluationLink
  (PredicateNode "operates-in")
  (ListLink (ConceptNode "Cycle-3-AutoreferentialLoop") (ConceptNode "Plane-Existential")))
(MemberLink (ConceptNode "Cycle-3-AutoreferentialLoop") (ConceptNode "Pattern-SixCycles"))

;; Heterogeneous Cycles
(ConceptNode "Cycle-4-MorphogeneticLoop")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-4-MorphogeneticLoop") (ConceptNode "Morphogenetic Positive Feedback Loop")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-4-MorphogeneticLoop") (ConceptNode "Heterogeneous")))
(EvaluationLink
  (PredicateNode "connects-parameters")
  (ListLink (ConceptNode "Cycle-4-MorphogeneticLoop") (ConceptNode "Physical-p") (ConceptNode "Physical-q")))
(MemberLink (ConceptNode "Cycle-4-MorphogeneticLoop") (ConceptNode "Pattern-SixCycles"))

(ConceptNode "Cycle-5-AutopoieticLoop")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-5-AutopoieticLoop") (ConceptNode "Autopoietic Loop")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-5-AutopoieticLoop") (ConceptNode "Heterogeneous")))
(EvaluationLink
  (PredicateNode "connects-planes")
  (ListLink (ConceptNode "Cycle-5-AutopoieticLoop") (ConceptNode "Plane-Physical") (ConceptNode "Plane-Logical")))
(EvaluationLink
  (PredicateNode "dialogue-between")
  (ListLink (ConceptNode "Cycle-5-AutopoieticLoop") (ConceptNode "Machine") (ConceptNode "Network")))
(MemberLink (ConceptNode "Cycle-5-AutopoieticLoop") (ConceptNode "Pattern-SixCycles"))

(ConceptNode "Cycle-6-AutogeneticMetaloop")
(EvaluationLink
  (PredicateNode "has-name")
  (ListLink (ConceptNode "Cycle-6-AutogeneticMetaloop") (ConceptNode "Autogenetic Metaloop")))
(EvaluationLink
  (PredicateNode "cycle-type")
  (ListLink (ConceptNode "Cycle-6-AutogeneticMetaloop") (ConceptNode "Heterogeneous")))
(EvaluationLink
  (PredicateNode "connects-planes")
  (ListLink (ConceptNode "Cycle-6-AutogeneticMetaloop") (ConceptNode "Plane-Logical") (ConceptNode "Plane-Existential")))
(EvaluationLink
  (PredicateNode "metacoupling")
  (ListLink (ConceptNode "Cycle-6-AutogeneticMetaloop") (ConceptNode "Identity") (ConceptNode "Production-Rules")))
(MemberLink (ConceptNode "Cycle-6-AutogeneticMetaloop") (ConceptNode "Pattern-SixCycles"))

;; Operational Closure
(EvaluationLink
  (PredicateNode "has-property")
  (ListLink
    (ConceptNode "Pattern-SixCycles")
    (ConceptNode "Operational Closure - All relations internal except entropic drift")))

;;;============================================================================
;;; VIABILITY LEVELS
;;;============================================================================

(ConceptNode "Viability-Physical")
(EvaluationLink
  (PredicateNode "requires-cycles")
  (ListLink (ConceptNode "Viability-Physical") (ConceptNode "Cycle-1-MatterRecycling")))

(ConceptNode "Viability-Living")
(EvaluationLink
  (PredicateNode "requires-cycles")
  (ListLink 
    (ConceptNode "Viability-Living") 
    (ConceptNode "Cycle-1-MatterRecycling")
    (ConceptNode "Cycle-2-HomeostasisLoop")
    (ConceptNode "Cycle-4-MorphogeneticLoop")
    (ConceptNode "Cycle-5-AutopoieticLoop")))

(ConceptNode "Viability-Conscious")
(EvaluationLink
  (PredicateNode "requires-cycles")
  (ListLink 
    (ConceptNode "Viability-Conscious") 
    (SetLink
      (ConceptNode "Cycle-1-MatterRecycling")
      (ConceptNode "Cycle-2-HomeostasisLoop")
      (ConceptNode "Cycle-3-AutoreferentialLoop")
      (ConceptNode "Cycle-4-MorphogeneticLoop")
      (ConceptNode "Cycle-5-AutopoieticLoop")
      (ConceptNode "Cycle-6-AutogeneticMetaloop"))))

(ConceptNode "Viability-Autonomous")
(EvaluationLink
  (PredicateNode "requires")
  (ListLink 
    (ConceptNode "Viability-Autonomous") 
    (ConceptNode "Viability-Conscious")
    (ConceptNode "High-Cycle-Strength")))

;; Viability hierarchy
(InheritanceLink (ConceptNode "Viability-Living") (ConceptNode "Viability-Physical"))
(InheritanceLink (ConceptNode "Viability-Conscious") (ConceptNode "Viability-Living"))
(InheritanceLink (ConceptNode "Viability-Autonomous") (ConceptNode "Viability-Conscious"))

;;;============================================================================
;;; METAMODEL INTEGRATION
;;;============================================================================

(ConceptNode "Schwarz-Metamodel")

(EvaluationLink
  (PredicateNode "has-author")
  (ListLink (ConceptNode "Schwarz-Metamodel") (ConceptNode "Eric Schwarz")))

(EvaluationLink
  (PredicateNode "has-year")
  (ListLink (ConceptNode "Schwarz-Metamodel") (ConceptNode "1993")))

(EvaluationLink
  (PredicateNode "has-epistemology")
  (ListLink (ConceptNode "Schwarz-Metamodel") (ConceptNode "Holistic Systemic Epistemology")))

(EvaluationLink
  (PredicateNode "has-logic")
  (ListLink (ConceptNode "Schwarz-Metamodel") (ConceptNode "Dual-Ternary Logic")))

(MemberLink (ConceptNode "Pattern-Spiral") (ConceptNode "Schwarz-Metamodel"))
(MemberLink (ConceptNode "Pattern-Helix") (ConceptNode "Schwarz-Metamodel"))
(MemberLink (ConceptNode "Pattern-SixCycles") (ConceptNode "Schwarz-Metamodel"))

;;; End of Schwarz Metamodel Atomese Representation
