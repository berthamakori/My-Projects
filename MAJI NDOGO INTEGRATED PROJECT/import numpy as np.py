import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D

# Function to compute a 2D Bézier curve
def compute_bezier_curve_2d(x, y, num_points=100):
    bezier_x = []
    bezier_y = []

    # Iterate over t values to compute the Bézier curve
    for t in np.linspace(0, 1, num_points):
        xt = (1 - t)**3 * x[0] + 3 * (1 - t)**2 * t * x[1] + 3 * (1 - t) * t**2 * x[2] + t**3 * x[3]
        yt = (1 - t)**3 * y[0] + 3 * (1 - t)**2 * t * y[1] + 3 * (1 - t) * t**2 * y[2] + t**3 * y[3]
        
        bezier_x.append(xt)
        bezier_y.append(yt)

    return bezier_x, bezier_y

# Function to compute a 3D Bézier curve
def compute_bezier_curve_3d(x, y, z, num_points=100):
    bezier_x = []
    bezier_y = []
    bezier_z = []

    # Iterate over t values to compute the Bézier curve
    for t in np.linspace(0, 1, num_points):
        xt = (1 - t)**3 * x[0] + 3 * (1 - t)**2 * t * x[1] + 3 * (1 - t) * t**2 * x[2] + t**3 * x[3]
        yt = (1 - t)**3 * y[0] + 3 * (1 - t)**2 * t * y[1] + 3 * (1 - t) * t**2 * y[2] + t**3 * y[3]
        zt = (1 - t)**3 * z[0] + 3 * (1 - t)**2 * t * z[1] + 3 * (1 - t) * t**2 * z[2] + t**3 * z[3]

        bezier_x.append(xt)
        bezier_y.append(yt)
        bezier_z.append(zt)

    return bezier_x, bezier_y, bezier_z

# Function to plot a 2D Bézier curve
def plot_2d_bezier(x, y):
    bezier_x, bezier_y = compute_bezier_curve_2d(x, y)
    plt.plot(bezier_x, bezier_y, label="Bézier Curve", color='b')
    
    plt.scatter(x, y, color='r', label="Control Points")
    plt.plot(x, y, linestyle='--', color='g', label="Control Polygon")

    plt.title("2D Bézier Curve")
    plt.xlabel("X")
    plt.ylabel("Y")
    plt.legend()
    plt.grid(True)
    plt.show()

# Function to plot a 3D Bézier curve
def plot_3d_bezier(x, y, z):
    bezier_x, bezier_y, bezier_z = compute_bezier_curve_3d(x, y, z)

    fig = plt.figure()
    ax = fig.add_subplot(111, projection='3d')

    ax.plot(bezier_x, bezier_y, bezier_z, label="Bézier Curve", color='b')
    
    ax.scatter(x, y, z, color='r', label="Control Points")
    ax.plot(x, y, z, linestyle='--', color='g', label="Control Polygon")

    ax.set_title("3D Bézier Curve")
    ax.set_xlabel("X")
    ax.set_ylabel("Y")
    ax.set_zlabel("Z")
    ax.legend()
    plt.show()

# Example usage:

# Define control points for 2D Bézier curve
x_2d = [2.5, 1.5, 6, 10]
y_2d = [0.5, 5, 5, 0.5]

# Plot 2D Bézier curve
plot_2d_bezier(x_2d, y_2d)

# Define control points for 3D Bézier curve
x_3d = [2.5, 1.5, 6, 10]
y_3d = [0.5, 5, 5, 0.5]
z_3d = [1.0, 2.0, 3.0, 4.0]

# Plot 3D Bézier curve
plot_3d_bezier(x_3d, y_3d, z_3d)
