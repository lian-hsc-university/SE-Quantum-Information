#import "../util.typ": *

= Evaluating Interpretations

== Thought Experiments
Now that we know four interpretations or rivaling theories to some extent, it's time to talk about what is right and what is wrong.
We will come to that part later, but first we should consider two well known thought experiments and see, what we can get from them.

=== Schrödinger's Cat
We all know Schrödinger's Cat, but just for a quick overview, let's establish what that thought experiment is again.

Let's imagine a sealed box.
In that box we put a radioactive material, a Geiger counter, a hammer, a flask of poison and a cat.
We connect the hammer and Geiger counter in such a way, that if the latter detects any radioactive decay in the radioactive material it destroys the flask of poison.
If the flask is destroyed, the cat obviously is dead.
We consider the two states of the cat as quantum states and assign them $ket(cat.alive)$ for alive and $ket(cat.dead)$ for dead.
As long as we don't take a look in that box, the cat can be considered in a superposition of dead and alive: $ (ket(cat.alive) + ket(cat.dead))/sqrt(2) $
The basic question which Schrödinger wanted to ask is, how long quantum superpositions last and when (if at all) they collapse.

The Copenhagen interpretation states, that the superposition states unchanged as long as we don't measure it (i.e. looking into the box). At the exact moment we measure the state (i.e. look into the box), the superposition collapses to either the dead or the alive state.
The wave function describes the system as consists of both the dead and alive state.

We already talked about Schrödinger's cat and dynamic collapse theories, but as a short summary, the state spontaneously collapses when some threshold (time, mass, etc.) is reached.

Bohmian Mechanics hopes, as a hidden-variable theory, that those hidden variables provide a non-local, causal and objective description that would resolve or eliminate thought experiments like Schrödinger's cat.
As that applies to all further thought experiments, we will leave Bohmian Mechanics out for now.

In the many-worlds interpretation after opening the box both the dead and the alive state exist, but are decoherent from each other.
"Observer states" corresponding to the cats dead and alive state are formed and entangled with each other.
Decoherence ensures, that those different states never interact with each other.

=== Wigner's Friend
Wigner's friend is another, lesser known thought experiment.
For that we need some system that can be in a superposition, let's say that is just a single Qubit, we put in the superposition: $ (ket(0) + ket(1))/sqrt(2) $
As we will have some other states involving $ket(0)$ and $ket(1)$ later, let's add an index $Q$ to know, that we refer to the state of the actual Qubit.
Then we assume an observer (let's call that one Wigner's friend), that is in a laboratory together with the Qubit.
We know, that Wigner's friend will measure the Qubit system at some point and thus know, if it is in state $ket(0)_Q$ or $ket(1)_Q$.
As a last component we need an observer of the observer (we call that one Wigner).
Wigner will ask his friend about the measurement at some point and, as a good friend does, his friend will tell him, what he measured.

From the point of view of Wigner, the laboratory can be in two possible states, which are that the Qubit is in state $ket(0)_Q$ and Wigner's friend measured $ket(0)_Q$, we call that state $ket(0)_F$ and that the Qubit is in state $ket(1)_Q$ and Wigner's friend measured $ket(1)_Q$, we call that state $ket(1)_F$.
The difference between the $Q$ and $F$ state is, that in the first one only the Qubit is relevant, while in the second one Wigner's friend and the laboratory are also "included".

As long as Wigner's friend does not tell Wigner about what he measured, the whole laboratory (i.e. the Qubit, Wigner's friend, etc.) is in a superposition of: $ (ket(0)_F + ket(1)_F)/sqrt(2) $
As soon as Wigner's friend answers Wigner's questions, that superposition collapses.

Now, unless Wigner is some sort of "privileged ultimate observer", his friend's point of view is equally valid as his own, and thus we get a paradox.
From Wigner's friend's point of view, the measurement happened (long) before Wigner asked about it and thus the state of the physical system has already collapsed.
The question now is: "When did the collapse occur?".
Wigner determined, that the Schrödinger equation for linear time evolution of quantum states cannot apply, if the physical entity involved is a conscious being.

For the Copenhagen interpretation that results in a seemingly incompatibility of the laws of deterministic continuous time evolution and the nondeterministic, discontinuous collapse.

The dynamic collapse theories have a clear answer to that.
The collapse happens, when some threshold is reached, surely a whole laboratory with a person in it is big enough that it would collapse.
So as soon as Wigner's friend measures, the system collapses.

With Bohmian mechanics, there are particle configurations in addition to the wave function, where the wave function just guides the particles.
So with Bohmian mechanics there is no "real" collapse at all.
The particle configuration has already determined the outcome of the measurement.
So according to Bohmian mechanics, this is no paradox, as the wave function itself is not a complete description of a system.

The many-worlds interpretation avoids the need to go into such things as consciousness cause collapse.
Hugh Everett III stated that the paradox of Wigner's friend is an "amusing, but extremely hypothetical drama".

=== Other Thought Experiments
Of course there are many more thought experiments, but we can't cover all of them here.
All of those thought experiments have different (or no) "solution" or "explanation" in the different interpretations.
In the end, there will always be a person who doesn't like an interpretation and tries to come up with some sort of thought experiment that tries to disprove a interpretation, then there will or will not be an answer of that and other interpretations on how to solve that.
There will probably always be some unsolved thought experiment in any interpretation.

== The "Correct" Interpretation
So with just those two thought experiments, we already see fundamental differences between the different interpretations.
But now which of them is correct?

It is safe to say, that we don't know.
We could compare that to the discussion of which religion is the correct one.
We don't know and we don't even know if there is a correct one.
So one very important thing to remember, when talking about quantum mechanics interpretations is, that we don't know if there is a correct one or even if there can be a correct one (i.e. if quantum mechanics as a whole is right -- see the dynamic collapse theories).