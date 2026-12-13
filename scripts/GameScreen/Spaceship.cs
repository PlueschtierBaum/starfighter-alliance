using Godot;
using System;

public partial class Spaceship : CharacterBody2D
{
	public const float Speed = 300.0f;

	public override void _PhysicsProcess(double delta)
	{
		// Bewegung basierend auf den Eingaben W, A, S, D
		Vector2 direction = Vector2.Zero;

		if (Input.IsActionPressed("move_left"))
		{
			direction.X -= 1; // Links
		}
		if (Input.IsActionPressed("move_right"))
		{
			direction.X += 1; // Rechts
		}
		if (Input.IsActionPressed("move_up"))
		{
			direction.Y -= 1; // Oben
		}
		if (Input.IsActionPressed("move_down"))
		{
			direction.Y += 1; // Unten
		}

		// Normiere die Richtung (Konstante Geschwindigkeit) und skaliere sie mit der Geschwindigkeit
		if (direction != Vector2.Zero)
		{
			direction = direction.Normalized() * Speed;
		}

		// Setze die neue Geschwindigkeit
		Velocity = direction;

		// Bewege das Raumschiff
		MoveAndSlide();
	}
}
