import pandas as pd, matplotlib.pyplot as plt
df = pd.read_csv('loadavg.csv')
df.plot(x='timestamp', y='load')
plt.title('My first AIOps metric')
plt.savefig('load.png')
