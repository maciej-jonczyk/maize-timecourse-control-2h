# Gene expression in maize seedlings - sampling in 2-hour interval

This code concerns comparison of two sampling methods for samples taken over 24 hour.
The question is: does physical pooling gives different results as *virtual* or *in-silico* pooling.

1. Physical pooling of samples taken hourly over 8 hours. The code is published in [maize-timecourse-control](https://github.com/maciej-jonczyk/maize-timecourse-control) repo (experiment named "control").
2. *In-silico* pooling of samples taken every 2 hours (experiment named "curve").

"curve" experiment was run for three cnsecutive days, serving as biological replications.
So for comparison "control" data had been reorganised. It consists of three biological replications * three days. So each biological replication is interpreted here as experiment with three days serving as replications.

Sampling scheme:

|exp|factor|values|
|:---:|:---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|curve|timepoint|1|2|3|4|5|6|7|8|9|10|11|12|
||pool-time|1|1|1|1|2|2|2|2|3|3|3|3|
||hour|18|20|22|24|2|4|6|8|10|12|14|16|
|control|pool-time|1|1|1|1|2|2|2|2|3|3|3|3|
||hours|18-01|18-01|18-01|18-01|02-09|02-09|02-09|02-09|10-17|10-17|10-17|10-17|


## Analysis steps

1. Explorative data analysis (EDA) for "curve" only.
2. EDA for joined "control" and "curve" experiments.
3. As in 2. but with "curve" data *in-silico* pooled as shown in "pool-time" row of table. Two versions were prepared, using sum and mean. 
4. Test - most probably Likelihood Ratio Test to check "experiment" effect.
