# Pricing a Vehicle-Minute
## What Robotaxi Quotes Reveal About Capacity

**Yiqing Zhang and Mirana Zhang** · Working paper

**Why do fares rise at rush hour when there is no driver to pay?** A robotaxi that accepts a ride now may be unavailable for another request. We study how much San Francisco riders are quoted for extra travel time and what those quotes reveal about the value of adding vehicles.

> **Ten extra ride minutes add $1.87 more to a Waymo quote in the evening peak than overnight**, holding road distance and quoted pickup wait fixed. The approximate 95% confidence interval for this difference is $1.15 to $2.59.

## What we found

| Question | Result | Evidence |
|---|---|---|
| How does the price of time change? | Each additional ride minute is associated with **45.5¢** at the evening peak and **26.8¢** overnight. | 7,681 eligible San Francisco offers |
| How much driving occurs without passengers? | **45.1%** of vehicle miles were empty, including pickup and repositioning. | 10.48 million completed Waymo trips in California in 2025 |
| What does a trip cost to serve? | Our baseline model accounts for **$11.71 per trip**, including **$6.40 for fleet support labor**. | California mileage combined with assumed staffing, vehicle and operating costs |
| How much could an expansion save riders? | With **10% more vehicle time**, savings can approach either **zero or $2.32 per baseline trip**. | A theoretical bound for a hypothetical market built from 1,820 peak offers |

## How we interpret the results

**Pricing.** We compare offers to different destinations from the same origin within a 15-minute window. We control for destination, road distance and quoted pickup wait. The estimated peak premium per ten extra minutes is similar when we allow comparisons across clock boundaries ($1.81) or compare recurring routes ($1.93). We observe offers only. The estimates describe the fare schedule and cannot establish how much riders paid or how automation changed prices.

**Capacity.** A higher price for travel time could reflect scarcer vehicles, higher operating costs or a change in markups. Even if we knew the initial value of a vehicle-minute, different demand curves could fit the same starting prices and imply very different savings. The $2.32 figure is the upper limit in the paper's original illustration with positive initial scarcity and a fixed basket of trips. With zero initial scarcity, the model predicts no fare change.

**Costs.** The cost extension separates the expense of maintaining a fleet from the extra expense of accepting a ride. For example, the model allocates a support team's wages across trips, but one longer ride may leave the team's payroll unchanged. Our $11.71 estimate excludes unallocated development and compliance expenses. Waymo's actual cost per trip remains unknown.

## Data and research status

- [San Francisco Waymo quotes](https://huggingface.co/datasets/purav/waymo_ride_estimates) cover January 17 to March 6, 2025. Of 57,103 offers, 57,094 have positive ride duration. The main design requires multiple destinations within an origin and quarter hour.
- [California operating reports](https://www.cpuc.ca.gov/regulatory-services/licensing/transportation-licensing-and-analysis-branch/autonomous-vehicle-programs/quarterly-reporting) provide fleet mileage and trip totals. We use the 2025 state figures to calibrate costs separately from the San Francisco quote analysis.
- [Robotaxi operating and labor cost model](https://doi.org/10.1016/j.tranpol.2024.10.010) supplies the staffing benchmark. Our 10,000-draw Stata replication reproduces the published baseline of $1.99 per vehicle mile to the nearest cent.

The next step is to measure how much extra remote assistance a longer trip requires and test how alternative cost assumptions change the paper's capacity bounds. The current savings illustration predates this cost extension.
