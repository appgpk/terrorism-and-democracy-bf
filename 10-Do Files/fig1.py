import pandas as pd
import matplotlib.pyplot as plt
from matplotlib.patches import Patch, Rectangle
from matplotlib import transforms
import numpy as np

# -----------------------------
# Load data
# -----------------------------
df = pd.read_csv('11-Final Output - Data for Analysis/FinalSample0a.csv')
df = df[['year','pref3','pref_military1','terrorist_attack']].dropna(subset=['year']).sort_values('year')

# -----------------------------
# Presidents timeline
# -----------------------------
presidents = [
    {"name":"Maurice Yaméogo",             "start":1960,    "end":1966,    "type":"Regular",      "coup":1966},
    {"name":"Sangoulé Lamizana",           "start":1966,    "end":1980,    "type":"Military",     "coup":1974},
    {"name":"Saye Zerbo",                  "start":1980,    "end":1982,    "type":"Military",     "coup":1980},
    {"name":"Jean-Baptiste Ouédraogo",     "start":1982,    "end":1983,    "type":"Military",     "coup":1982},
    {"name":"Thomas Sankara",              "start":1983,    "end":1987,    "type":"Military",     "coup":1983},
    {"name":"Blaise Compaoré",             "start":1987,    "end":2014,    "type":"Regular",      "coup":2014},
    {"name":"Michel Kafando (Trans.)",     "start":2014,    "end":2015,    "type":"Transitional", "coup":2015},
    {"name":"Roch Marc Christian Kaboré",  "start":2015,    "end":2022,    "type":"Regular",      "coup":2022},
    {"name":"Paul-Henri S. Damiba",        "start":2022,    "end":2022.75, "type":"Military",     "coup":2022.75},
    {"name":"Ibrahim Traoré",              "start":2022.75, "end":2025,    "type":"Military",     "coup":None},
]
type_colors = {"Regular":"#cfe2f3", "Transitional":"#f8cbad", "Military":"#9bbb59"}

# -----------------------------
# Figure & axes
# -----------------------------
fig, ax1 = plt.subplots(figsize=(14, 8))
ax2 = ax1.twinx()  # preferences

# -----------------------------
# Main series
# -----------------------------
attacks = df['terrorist_attack'].fillna(0)
ax1.bar(df['year'], attacks, alpha=0.35, color='steelblue', width=0.6, zorder=2, label='Terrorist attacks')
ax1.set_ylabel('Terrorist Attacks', color='steelblue', fontsize=12)
ax1.tick_params(axis='y', labelcolor='steelblue')

pref3   = df[['year','pref3']].dropna()
prefmil = df[['year','pref_military1']].dropna()
ax2.plot(pref3['year'],   pref3['pref3'],   marker='o', linewidth=2.5, markersize=6,
         color='darkgreen',  label='Support for democracy', zorder=3)
ax2.plot(prefmil['year'], prefmil['pref_military1'], marker='s', linewidth=2.5, markersize=6,
         color='darkorange', label='Support for military rule', zorder=3)
ax2.set_ylabel('Share Supporting (0–1)', color='darkgreen', fontsize=12)
ax2.tick_params(axis='y', labelcolor='darkgreen')
ax2.set_ylim(0, 1)

# -----------------------------
# Coup guide lines (thin, dotted)
# -----------------------------
for p in presidents:
    if p.get('coup'):
        ax1.axvline(x=p['coup'], color='red', alpha=0.25, linestyle=':', linewidth=1, zorder=1.5)

# -----------------------------
# PRESIDENT BOXES INSIDE THE PLOT
# -----------------------------
y0_axes   = 0.03   # where the first (smallest) box sits
h0_axes   = 0.035  # height of the first box
grow       = 1.12  # each next box is larger by this factor
vgap_axes  = 0.012 # vertical gap between boxes
name_pad   = 0.006 # label padding above the box
label_rot  = 90    # 90 vertical, 45 diagonal

blend = transforms.blended_transform_factory(ax1.transData, ax1.transAxes)

# compute heights and bottoms in axes fraction
heights_axes = []
h = h0_axes
for _ in range(len(presidents)):
    heights_axes.append(h)
    h *= grow

bottoms_axes = []
y = y0_axes
for i in range(len(presidents)):
    bottoms_axes.append(y)
    y += heights_axes[i] + vgap_axes

# draw boxes + coup dot + name above
for (p, yb, hh) in zip(presidents, bottoms_axes, heights_axes):
    left, width = p['start'], p['end'] - p['start']

    rect = Rectangle((left, yb), width, hh,
                     facecolor=type_colors.get(p['type'], '#dddddd'),
                     edgecolor='black', linewidth=1.0, alpha=0.80, zorder=1,
                     transform=blend, clip_on=False)
    ax1.add_patch(rect)

    if p.get('coup'):
        x_mid = (p['start'] + p['end'])/2
        ax1.scatter(x_mid, yb + hh/2,
                    s=120, marker='o', color='#eeb4bd',
                    edgecolor='firebrick', linewidth=1.2, zorder=2,
                    transform=blend, clip_on=False)

    ax1.text(left + width/2, yb + hh + name_pad, p['name'],
             ha='center', va='bottom', rotation=label_rot, fontsize=9, color='black',
             transform=blend, zorder=3, clip_on=False)

# -----------------------------
# Axes, grid OFF, legend, title
# -----------------------------
xmin = 1960
xmax = 2025
ax1.set_xlim(xmin - 0.5, xmax + 0.5)
ax1.set_ylim(0, attacks.max() * 1.12 if attacks.max() > 0 else 1)

# ❌ remove grid
ax1.grid(False)
ax2.grid(False)

# ✅ show every year tick
ax1.set_xticks(np.arange(xmin, xmax + 1, 1))
ax1.set_xticklabels(np.arange(xmin, xmax + 1, 1), rotation=45, ha='right', fontsize=9)

# -----------------------------
# Legend
# -----------------------------
handles1, labels1 = ax1.get_legend_handles_labels()
handles2, labels2 = ax2.get_legend_handles_labels()
timeline_handles = [
    Patch(facecolor=type_colors['Regular'], edgecolor='black', alpha=0.80, label='Regular Gov'),
    Patch(facecolor=type_colors['Military'], edgecolor='black', alpha=0.80, label='Military Gov'),
    Patch(facecolor=type_colors['Transitional'], edgecolor='black', alpha=0.80, label='Transitional'),
    plt.Line2D([0],[0], marker='o', color='w', markerfacecolor='#eeb4bd',
               markeredgecolor='firebrick', markeredgewidth=1.2, markersize=8, label='Deposed by Coup')
]
ax1.legend(handles1 + handles2 + timeline_handles,
           labels1 + labels2 + ['Regular Gov','Military Gov','Transitional','Deposed by Coup'],
           loc='upper left', bbox_to_anchor=(1.02, 1), fontsize=10, frameon=True)

plt.title('Burkina Faso: Terrorism, Public Opinion & Political Transitions (1960–2025)',
          fontsize=14, fontweight='bold', pad=20)
ax1.set_xlabel('Year', fontsize=12)

fig.tight_layout()
plt.savefig('Latex Graphs/burkina_timeline.png', bbox_inches='tight')

plt.show()

