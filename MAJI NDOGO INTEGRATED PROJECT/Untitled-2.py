import matplotlib.pyplot as plt

# Linear interpolation function
def linear_interpolation(p0, p1, t):
    return (1 - t) * p0 + t * p1

# Split Bezier function using de Casteljau's algorithm
def split_bezier(p0, p1, p2, p3, t):
    if t == 0:
        return [p0]
    elif t == 1:
        return [p3]
    else:
        # Calculate mid points for curve subdivision
        q0 = linear_interpolation(p0, p1, t)
        q1 = linear_interpolation(p1, p2, t)
        q2 = linear_interpolation(p2, p3, t)
        r0 = linear_interpolation(q0, q1, t)
        r1 = linear_interpolation(q1, q2, t)
        b = linear_interpolation(r0, r1, t)
        # Recursively split into left and right halves
        left_h = split_bezier(p0, q0, r0, b, t)
        right_h = split_bezier(b, r1, q2, p3, t)
        return left_h + right_h[1:]

# Clip segment function
def clip_line(p_start, p_end, x_min, y_min, x_max, y_max):
    if (x_min <= p_start[0] <= x_max and y_min <= p_start[1] <= y_max and
        x_min <= p_end[0] <= x_max and y_min <= p_end[1] <= y_max):
        return [p_start, p_end]  # Points within rectangle
    elif (p_end[0] < x_min or p_start[0] > x_max or
          p_end[1] < y_min or p_start[1] > y_max):
        return []  # Points outside rectangle
    else:
        # Calculate intersection points if partial intersection occurs
        t_start = max(0, (x_min - p_start[0]) / (p_end[0] - p_start[0])) if p_end[0] != p_start[0] else 0
        t_end = min(1, (x_max - p_start[0]) / (p_end[0] - p_start[0]) if p_end[0] != p_start[0] else 1,
                     (y_max - p_start[1]) / (p_end[1] - p_start[1]) if p_end[1] != p_start[1] else 1,
                     (y_min - p_start[1]) / (p_end[1] - p_start[1]) if p_end[1] != p_start[1] else 1)
        intersection_start = [linear_interpolation(p_start[0], p_end[0], t_start),
                              linear_interpolation(p_start[1], p_end[1], t_start)]
        intersection_end = [linear_interpolation(p_start[0], p_end[0], t_end),
                            linear_interpolation(p_start[1], p_end[1], t_end)]
        return [intersection_start, intersection_end]  # Portion of the segment inside the rectangle

# Clip Bezier function
def clip_curve(p0, p1, p2, p3, x_min, y_min, x_max, y_max):
    bounding_box = [p0, p1, p2, p3]
    x_min_curve = min(point[0] for point in bounding_box)
    x_max_curve = max(point[0] for point in bounding_box)
    y_min_curve = min(point[1] for point in bounding_box)
    y_max_curve = max(point[1] for point in bounding_box)

    if (x_min_curve > x_max or x_max_curve < x_min or
        y_min_curve > y_max or y_max_curve < y_min):
        return []  # No intersection, curve entirely outside rectangle

    t_step = 0.01  # Step size for curve subdivision
    t_values = [t * t_step for t in range(int(1 / t_step) + 1)]
    segments = [p0]  # Start with the first control point

    # Split the curve into smaller segments using de Casteljau's algorithm
    for t in t_values[1:]:
        new_segments = []
        for i in range(len(segments) - 1):
            p_start = segments[i]
            p_end = segments[i + 1]
            new_segments.extend(split_bezier(p_start , p1, p2, p_end, t))
        segments = new_segments

    # Clip each segment against the screen rectangle
    clipped_segments = []
    for segment in segments:
        clipped = clip_line(segment[0], segment[1], x_min, y_min, x_max, y_max)
        if clipped:
            clipped_segments.append(clipped)

    return clipped_segments

# Define the control points of the Bezier curve
start_point = (100, 100)
control_point1 = (200, 300)
control_point2 = (400, 200)
end_point = (500, 100)

# Define the screen rectangle
rect_x_min = 150
rect_y_min = 150
rect_x_max = 450
rect_y_max = 250

# Clip the curve against the screen rectangle
clipped_segments = clip_curve(start_point, control_point1, control_point2, end_point, rect_x_min, rect_y_min, rect_x_max, rect_y_max)

# Plot the original curve and clipped segments
plt.plot([start_point[0], control_point1[0], control_point2[0], end_point[0]],
         [start_point[1], control_point1[1], control_point2[1], end_point[1]], 'r-', label='Original Curve')
for segment in clipped_segments:
    x_coords = [point[0] for point in segment]
    y_coords = [point[1] for point in segment]
    plt.plot(x_coords, y_coords, 'b-', label='Clipped Segment')

# Set plot limits and labels
plt.xlim(0, 600)
plt.ylim(0, 400)
plt.xlabel('x')
plt.ylabel('y')
plt.title('Clipping Bezier Against a Screen Rectangle')
plt.legend()

# Display plot
plt.show()