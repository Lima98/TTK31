#import "@preview/dvdtyp:1.0.1": *

#show: dvdtyp.with(
  title: "Exercise 1 - Helicopter",
  subtitle: [TTK31],
  author: "Jan-Øivind Lima",
  accent: highlight,
)

#show link: underline
#show link: set text(fill: highlight)

#set math.mat(delim: "[")

#outline(depth: none)

= Analysis of $2^(8-4)$ factorial design 

== Plot analysis
#figure(
  grid(
    columns: (1fr,1fr),
  image("half-normal.png",width: 90%),
  image("pareto.png", width: 90%),
  ),
  caption: "Half-normal plot and Pareto chart of the effects."
  )

As seen in the figure only the wing length seems to have a significant effect on the flight time of the helicopter. We see that the body length is above the t-Value limit, meaning we could argue that it is an important effect.  

== ANOVA

#figure(
  image("image-2.png", width: 70%),
  caption: "ANOVA table for the full model."
  )
The ANOVA table shows that only wing length is part of the analysis, meaning that this model only takes that variable in account.
It is however the only variable with statistic significance so it seems reasonable. 
#figure(
  image("image-3.png", width: 70%),
  caption: "Fit statistic for the reduced model."
  )
For the fit statistic we that the $R^2$ value is only at 0.78, which is not very high, this is kind of expected seeing as we only have one varibale in the model. 

I would not call this model acceptable, we only have one variable in the model and the $R^2$ value is not very high.

The sings of the effects are quite logical, if we consider the two effects discussed so far we see that the wing length has a positive sign, which makes sens since longer wings give more lift which results in longer flight time. And for the body length it it logical to assume that this adds a lot of relative weight to the plane which in turn reduces the flight time. 


#pagebreak()
== Residual plots

#figure(
  image("image-4.png",width: 70%),
  caption: "Residual plots."
  )

  As we can see there is one clear outlier, this is Std\#4 Run\#1. 

== Model Graphs
#figure(
 image("image-5.png",width: 70%), 
 caption: "Model graph with a single variable."
)
This graph simply shows the model with the single factor, wing length. The model predicts a slight increase in flight time with increased wing length.

== Plot analysis 2

#figure(
  image("image-6.png", width: 90%),
  caption: "Half-normal plot and Pareto chart with Exp4 removed."
     )

Now we can see that we have more variable over the bonferroni limit, meaning we have more significant effects. 
Now we have in addition to wing length, also body length and paper type as a significant effect.

== ANOVA 2

#figure(
  grid(
    columns: (1fr,1fr),
  image("anova-2.png",width: 90%),
  image("fit-stat-2.png", width: 90%),
  ),
  caption: "Half-normal plot and Pareto chart of the effects."
  )
As compared to the model using all the data this seems like a much more acceptable model, here we have several significant effects and the $R^2$ value is 0.96 which is very good. 

The signs are as expected for the two already discussed, however the effect of "paper type" is harder to interpret since there are two paper typses Regular and Bond, depending on which one is coded as +1 and which one is coded as -1 the effect will change sign. 

== Residual plots 2
#figure(
image("image-7.png",width: 70%),
caption: "Residuals for the model with Exp4 removed."
)

There does not seem to be any clear outliers in this model.
== Model Graphs 2
#figure(
  image("image-8.png",width: 50%),
 caption: "Graph of the 'paper type' effect."
)
A very slight improvement when using "Bond" paper over "Regular" paper.

#figure(
image("image-9.png",width: 50%),
 caption: "Graph of the 'wing length' effect."
)
Here we se a clear improvement of flight time with increased wing length.

#figure(
image("image-10.png",width: 50%),
 caption: "Graph of the 'body length' effect."
)
Lastly we see a decrease in flight time when increasing body weight. 

= Analysis of $2^4$ design


#figure(
image("image-11.png",width: 70%),
caption: "Half-normal plot and Pareto chart of the effects."
)
Here are the selected effects that seems to be significant.


== ANOVA
#figure(
 image("image-12.png",width: 70%),
  caption: "ANOVA table for the selected model."
)
#figure(
  image("image-13.png",width: 70%),
  caption: "Fit statistic for the selected model."
)

The model does not have a very good $R^2$ value, in addition it has a lot of effects baked in which are not statistically significant.

== Residuals

#figure(
image("image-14.png",width: 70%),
caption: "Residual plots for the selected model."
)
There does not seem to be any clear outliers in this particular model. 

The interaction terms in this model is AC(wing area and body width), AD(wing area and body length) and BC(wing ratio and body width).

- AC: A larger wing area combined with a wider body might create more drag, which could negatively impact flight time. The interaction effect could be negative if the increased drag outweighs the benefits of a larger wing area.
- AD: A larger wing area can provide more lift, which is generally beneficial for flight time. However, a longer body length can increase weight and drag. The interaction effect could be positive if the lift from the larger wing area compensates for the increased drag and weight from the longer body.
- BC: A higher wing ratio (longer wings relative to their width) can improve lift and gliding ability, which is beneficial for flight time. A wider body can increase drag, which is detrimental to flight time. The interaction effect could be negative if the increased drag from the wider body outweighs the benefits of a higher wing ratio.

== Model Graphs
#figure(
 image("image-15.png", width: 50%),
 caption: "Graph of the 'wing area' effect."
)
#figure(
 image("image-16.png", width: 50%),
 caption: "Graph of the 'body width' effect."
)
#figure(
  image("image-17.png", width: 50%),
 caption: "Graph of the 'wing ratio' effect."
)
#figure(
  image("image-18.png", width: 50%),
 caption: "Graph of the 'body length' effect."
)
I am not sure about "interpret the plots" ,they seem quite self explanatory. Some of the effects are smaller than the others, and one of them is negative.


#pagebreak()
== Optimization

#figure(
  image("image-19.png",width: 40%),
 caption: "Optimization plot."
)
#figure(
  image("image-20.png",width: 40%),
 caption: "Prediction profiler."
)
#figure(
 image("image-21.png",width: 40%),
 caption: "Prediction profiler."
)

If I am reading the plots correctly the optimal settings are:

- A wing area: 4
- B wing ratio: 0.98
- C Body width: -0.99
- D Body length: 1