# Bended Ray Selector

A curved ray-based selection system built with **Godot 4 and GDScript**, exploring an alternative approach to traditional straight-ray interaction in 3D environments.

Bended Ray Selector uses a **quadratic Bézier curve** to create a flexible pointing mechanism. By manipulating the curve's control point, users can bend the ray around obstacles and reach objects that may be difficult to target with a conventional straight pointer.

---

## Overview

Traditional ray-based selection systems use a straight line extending from a controller or pointing device. While effective in many situations, straight rays can become restrictive when objects are obstructed or difficult to reach.

This project explores a curved alternative using quadratic Bézier mathematics. The ray is generated dynamically from three points, allowing its curvature to be adjusted during interaction.

The project is designed as an experimental foundation for more flexible 3D interaction and future VR applications.

## Features

- **Curved Ray Generation** – Generates a smooth selection path using quadratic Bézier curves.
- **Dynamic Curve Adjustment** – Modifies the ray's curvature through an adjustable control point.
- **3D Visualization** – Renders the generated curve in the scene.
- **Collision Detection** – Supports detecting objects along the curved selection path.
- **Modular Architecture** – Separates curve generation, rendering, collision detection, and selection management.
- **VR-Oriented Design** – Uses a controller-based interaction concept that can be extended with OpenXR.

## How It Works

The selection ray is constructed using a quadratic Bézier curve defined by three control points:

| Point | Description |
|---|---|
| P0 – Start Point | Origin of the ray, attached to the right-hand controller. |
| P1 – Control Point | Determines the curvature of the ray and is influenced by the left-hand controller. |
| P2 – End Point | Defines the destination of the ray based on its forward direction and configured length. |

The curve is calculated using the following equation:

\[
B(t) = (1-t)^2P_0 + 2(1-t)tP_1 + t^2P_2
\]

Where:

- \(P_0\) represents the starting position.
- \(P_1\) controls the curvature.
- \(P_2\) represents the ending position.
- \(t\) ranges from 0 to 1.

By adjusting the control point, the system changes the curvature dynamically while maintaining the same start and end points.

## System Architecture

The project follows a modular structure in which each component has a dedicated responsibility.

| Component | Responsibility |
|---|---|
| Curve Generator | Calculates points along the quadratic Bézier curve. |
| Curve Renderer | Visualizes the generated curve in the 3D environment. |
| Collision Detector | Handles collision checks along the curved path. |
| Selection Manager | Processes detected objects and manages selection logic. |

This separation makes individual components easier to understand, maintain, and extend.

## Technology Stack

| Technology | Purpose |
|---|---|
| Godot Engine 4 | Game engine and 3D environment |
| GDScript | Implementation and interaction logic |
| Quadratic Bézier Curves | Mathematical curve generation |
| 3D Collision Detection | Object detection and interaction |
| OpenXR | Potential VR integration |

## Getting Started

### Prerequisites

- Godot Engine 4.x
- Git (optional, for cloning the repository)

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/11Charan/BendedRaySelector.git
```

**2. Open the project**

- Launch Godot Engine.
- Select **Import**.
- Navigate to the cloned repository.
- Select `project.godot`.

**3. Run the project**

Open the main scene and press `F6` to run the current scene, or press `F5` to run the configured main project scene.

## Project Structure

```text
BendedRaySelector/
│
├── Scripts/
│   ├── CurveGenerator.gd
│   ├── CurveRenderer.gd
│   ├── Collider.gd
│   └── SelectionManager.gd
│
├── Main.tscn
├── project.godot
├── icon.svg
└── README.md
```

*Note: The structure above illustrates the intended component organization. Actual filenames may differ depending on the current repository implementation.*

## Potential Improvements

- Integrate the system with OpenXR for standalone VR interaction.
- Improve collision detection and selection accuracy along the curved path.
- Add visual feedback when a selectable object is detected.
- Optimize curve generation and collision checks.
- Explore additional curve manipulation techniques for more natural interaction.

## Purpose

This project explores how mathematical curve generation can improve interaction techniques in 3D environments. It combines procedural geometry, spatial interaction, and collision detection to investigate a more flexible alternative to conventional ray-based selection.

## Author

**Sricharan Sureshkumar**

- GitHub: [@11Charan](https://github.com/11Charan)
- Project Repository: [BendedRaySelector](https://github.com/11Charan/BendedRaySelector)

---

*Developed as an experimental 3D interaction project using Godot Engine.*
