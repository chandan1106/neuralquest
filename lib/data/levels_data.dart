import 'package:flutter/material.dart';
import 'models/game_models.dart';

final List<GameLevel> allLevels = [
  _level1(),
  _level2(),
  _level3(),
  _level4(),
  _level5(),
  _level6(),
  _level7(),
  _level8(),
  _level9(),
  _level10(),
];

GameLevel _level1() => GameLevel(
  id: 1, title: 'Vector Vault', subtitle: 'Vectors & Dot Products',
  description: 'Master the building blocks of AI - vectors, norms, and dot products.',
  icon: Icons.arrow_forward, color: const Color(0xFF7C4DFF), secondaryColor: const Color(0xFF00E5FF), requiredXp: 0,
  subStages: [
    SubStage(id: 1, title: 'What is a Vector?', questions: [
      Question(id: 'v1q1', question: 'A vector is a quantity that has both:', type: ChallengeType.mcq,
        options: ['Magnitude only', 'Direction only', 'Magnitude and direction', 'Neither'], answer: 'Magnitude and direction',
        explanation: 'Vectors represent quantities with both magnitude (size) and direction, like velocity or force.', hint: 'Think about an arrow.'),
      Question(id: 'v1q2', question: 'What is the dimension of vector [3, 5, 2]?', type: ChallengeType.mathSolve,
        answer: '3', explanation: 'The dimension equals the number of elements. [3,5,2] has 3 elements.', hint: 'Count the elements.'),
      Question(id: 'v1q3', question: 'In ML, a feature vector with 784 elements could represent:', type: ChallengeType.mcq,
        options: ['A 28x28 pixel image', 'A sentence', 'A single number', 'A color'], answer: 'A 28x28 pixel image',
        explanation: '28×28 = 784 pixels. This is exactly the MNIST handwritten digit format!'),
    ]),
    SubStage(id: 2, title: 'Vector Addition', questions: [
      Question(id: 'v2q1', question: '[2, 3] + [4, 1] = ?  Enter as: x,y', type: ChallengeType.mathSolve,
        answer: '6,4', explanation: 'Add element-wise: [2+4, 3+1] = [6, 4]'),
      Question(id: 'v2q2', question: 'Vector addition is commutative. This means:', type: ChallengeType.mcq,
        options: ['a+b = b+a', 'a+b = a-b', 'a+b = 0', 'Order matters'], answer: 'a+b = b+a',
        explanation: 'Commutative means the order does not matter: a+b always equals b+a.'),
      Question(id: 'v2q3', question: '[1,0,3] + [2,5,-1] = ? Enter as x,y,z', type: ChallengeType.mathSolve,
        answer: '3,5,2', explanation: '[1+2, 0+5, 3+(-1)] = [3, 5, 2]'),
    ]),
    SubStage(id: 3, title: 'Scalar Multiplication', questions: [
      Question(id: 'v3q1', question: '3 × [2, -1] = ? Enter as x,y', type: ChallengeType.mathSolve,
        answer: '6,-3', explanation: 'Multiply each element: [3×2, 3×(-1)] = [6, -3]'),
      Question(id: 'v3q2', question: 'Multiplying a vector by -1 does what?', type: ChallengeType.mcq,
        options: ['Doubles it', 'Reverses its direction', 'Makes it zero', 'Rotates 90°'], answer: 'Reverses its direction',
        explanation: 'Multiplying by -1 flips the vector to point in the opposite direction.'),
    ]),
    SubStage(id: 4, title: 'Dot Product', questions: [
      Question(id: 'v4q1', question: '[1,2,3] · [4,5,6] = ?', type: ChallengeType.mathSolve,
        answer: '32', explanation: '1×4 + 2×5 + 3×6 = 4 + 10 + 18 = 32'),
      Question(id: 'v4q2', question: 'If two vectors are perpendicular, their dot product is:', type: ChallengeType.mcq,
        options: ['1', '-1', '0', 'Infinity'], answer: '0',
        explanation: 'Perpendicular (orthogonal) vectors have a dot product of zero. This is key in ML for feature independence!'),
      Question(id: 'v4q3', question: '[2,0] · [0,5] = ?', type: ChallengeType.mathSolve,
        answer: '0', explanation: '2×0 + 0×5 = 0. These vectors are perpendicular!'),
    ]),
    SubStage(id: 5, title: 'Vector Norms', questions: [
      Question(id: 'v5q1', question: 'The L2 norm (length) of [3, 4] is:', type: ChallengeType.mathSolve,
        answer: '5', explanation: '√(3² + 4²) = √(9+16) = √25 = 5. Classic 3-4-5 triangle!'),
      Question(id: 'v5q2', question: 'In ML, normalizing a vector means making its length equal to:', type: ChallengeType.mcq,
        options: ['0', '1', '100', 'Its max value'], answer: '1',
        explanation: 'Normalization scales a vector to unit length (1), preserving direction. Used everywhere in ML!'),
      Question(id: 'v5q3', question: 'The L1 norm of [3, -4, 2] is (sum of absolute values):', type: ChallengeType.mathSolve,
        answer: '9', explanation: '|3| + |-4| + |2| = 3 + 4 + 2 = 9. L1 norm is used in Lasso regularization.'),
    ]),
  ],
);

GameLevel _level2() => GameLevel(
  id: 2, title: 'Matrix Maze', subtitle: 'Matrix Operations',
  description: 'Navigate through matrix operations - the language of neural networks.',
  icon: Icons.grid_on, color: const Color(0xFF00E5FF), secondaryColor: const Color(0xFF7C4DFF), requiredXp: 100,
  subStages: [
    SubStage(id: 1, title: 'Matrix Basics', questions: [
      Question(id: 'm1q1', question: 'A 3×2 matrix has how many elements?', type: ChallengeType.mathSolve,
        answer: '6', explanation: '3 rows × 2 columns = 6 elements.'),
      Question(id: 'm1q2', question: 'In a neural network, weight matrices connect:', type: ChallengeType.mcq,
        options: ['Inputs to outputs', 'Layers to layers', 'Loss to optimizer', 'Data to labels'], answer: 'Layers to layers',
        explanation: 'Weight matrices define how neurons in one layer connect to the next layer.'),
      Question(id: 'm1q3', question: 'The transpose of a 2×3 matrix has shape:', type: ChallengeType.mcq,
        options: ['2×3', '3×2', '3×3', '2×2'], answer: '3×2',
        explanation: 'Transpose swaps rows and columns, so 2×3 becomes 3×2.'),
    ]),
    SubStage(id: 2, title: 'Matrix Multiplication', questions: [
      Question(id: 'm2q1', question: 'To multiply A(2×3) × B, B must have how many rows?', type: ChallengeType.mathSolve,
        answer: '3', explanation: 'For A×B, columns of A must equal rows of B. A has 3 columns, so B needs 3 rows.'),
      Question(id: 'm2q2', question: 'A(2×3) × B(3×4) gives a matrix of shape:', type: ChallengeType.mcq,
        options: ['2×4', '3×3', '2×3', '4×2'], answer: '2×4',
        explanation: 'Result shape = (rows of A) × (columns of B) = 2×4.'),
    ]),
    SubStage(id: 3, title: 'Identity & Inverse', questions: [
      Question(id: 'm3q1', question: 'The identity matrix has 1s on the:', type: ChallengeType.mcq,
        options: ['First row', 'Last column', 'Main diagonal', 'Everywhere'], answer: 'Main diagonal',
        explanation: 'The identity matrix has 1s on the main diagonal and 0s everywhere else. A×I = A.'),
      Question(id: 'm3q2', question: 'A × A⁻¹ equals the:', type: ChallengeType.mcq,
        options: ['Zero matrix', 'Identity matrix', 'Transpose', 'Determinant'], answer: 'Identity matrix',
        explanation: 'Multiplying a matrix by its inverse gives the identity matrix.'),
    ]),
    SubStage(id: 4, title: 'Determinant', questions: [
      Question(id: 'm4q1', question: 'det([[2,1],[3,4]]) = 2×4 - 1×3 = ?', type: ChallengeType.mathSolve,
        answer: '5', explanation: 'For 2×2: det = ad - bc = 2×4 - 1×3 = 8 - 3 = 5.'),
      Question(id: 'm4q2', question: 'If the determinant of a matrix is 0, the matrix is:', type: ChallengeType.mcq,
        options: ['Invertible', 'Singular (not invertible)', 'Symmetric', 'Diagonal'], answer: 'Singular (not invertible)',
        explanation: 'A zero determinant means the matrix is singular and cannot be inverted.'),
    ]),
    SubStage(id: 5, title: 'Eigenvalues', questions: [
      Question(id: 'm5q1', question: 'In PCA (dimensionality reduction), we use:', type: ChallengeType.mcq,
        options: ['Eigenvalues & eigenvectors', 'Determinants', 'Inverses', 'Transposes'], answer: 'Eigenvalues & eigenvectors',
        explanation: 'PCA finds principal components using eigenvectors of the covariance matrix.'),
      Question(id: 'm5q2', question: 'An eigenvector, when transformed by its matrix, only gets:', type: ChallengeType.mcq,
        options: ['Rotated', 'Scaled', 'Deleted', 'Transposed'], answer: 'Scaled',
        explanation: 'Av = λv. The eigenvector v only gets scaled by eigenvalue λ, not rotated.'),
    ]),
  ],
);

GameLevel _level3() => GameLevel(
  id: 3, title: 'Probability Playground', subtitle: 'Probability & Statistics',
  description: 'Understand randomness, distributions, and Bayes theorem.',
  icon: Icons.casino, color: const Color(0xFFFF4081), secondaryColor: const Color(0xFFFF9100), requiredXp: 250,
  subStages: [
    SubStage(id: 1, title: 'Probability Basics', questions: [
      Question(id: 'p1q1', question: 'P(A) + P(not A) always equals:', type: ChallengeType.mathSolve,
        answer: '1', explanation: 'An event either happens or it doesn\'t. Total probability = 1.'),
      Question(id: 'p1q2', question: 'P(head) for a fair coin is:', type: ChallengeType.mathSolve,
        answer: '0.5', explanation: 'A fair coin has equal probability: 1/2 = 0.5.'),
    ]),
    SubStage(id: 2, title: 'Conditional Probability', questions: [
      Question(id: 'p2q1', question: 'P(A|B) means probability of A:', type: ChallengeType.mcq,
        options: ['And B', 'Or B', 'Given B happened', 'Without B'], answer: 'Given B happened',
        explanation: 'The "|" symbol means "given that". P(A|B) = probability of A knowing B occurred.'),
      Question(id: 'p2q2', question: 'Bayes\' Theorem lets us:', type: ChallengeType.mcq,
        options: ['Calculate gradients', 'Update beliefs with new evidence', 'Multiply matrices', 'Sort data'],
        answer: 'Update beliefs with new evidence', explanation: 'Bayes\' Theorem: P(H|E) = P(E|H)×P(H)/P(E). It updates our hypothesis given evidence.'),
    ]),
    SubStage(id: 3, title: 'Distributions', questions: [
      Question(id: 'p3q1', question: 'The bell curve is called the:', type: ChallengeType.mcq,
        options: ['Uniform', 'Normal/Gaussian', 'Poisson', 'Bernoulli'], answer: 'Normal/Gaussian',
        explanation: 'The Gaussian/Normal distribution is the classic bell curve, central to statistics and ML.'),
      Question(id: 'p3q2', question: 'Mean of [2, 4, 6, 8] = ?', type: ChallengeType.mathSolve,
        answer: '5', explanation: '(2+4+6+8)/4 = 20/4 = 5.'),
    ]),
    SubStage(id: 4, title: 'Expected Value', questions: [
      Question(id: 'p4q1', question: 'Expected value of a fair die (1-6):', type: ChallengeType.mathSolve,
        answer: '3.5', explanation: '(1+2+3+4+5+6)/6 = 21/6 = 3.5.'),
      Question(id: 'p4q2', question: 'Variance measures how much data:', type: ChallengeType.mcq,
        options: ['Moves right', 'Spreads from mean', 'Grows over time', 'Correlates'], answer: 'Spreads from mean',
        explanation: 'Variance quantifies the spread/dispersion of data points around the mean.'),
    ]),
    SubStage(id: 5, title: 'ML Connections', questions: [
      Question(id: 'p5q1', question: 'Softmax converts scores into:', type: ChallengeType.mcq,
        options: ['Integers', 'Probabilities that sum to 1', 'Negative values', 'Binary 0/1'],
        answer: 'Probabilities that sum to 1', explanation: 'Softmax normalizes logits into a probability distribution. Used in classification output layers.'),
      Question(id: 'p5q2', question: 'Maximum Likelihood Estimation (MLE) finds parameters that:', type: ChallengeType.mcq,
        options: ['Minimize data', 'Maximize probability of observed data', 'Delete outliers', 'Average everything'],
        answer: 'Maximize probability of observed data', explanation: 'MLE finds model parameters that make the observed data most probable.'),
    ]),
  ],
);

GameLevel _level4() => GameLevel(
  id: 4, title: 'Calculus Cavern', subtitle: 'Derivatives & Gradients',
  description: 'Master the math behind how neural networks learn.',
  icon: Icons.trending_up, color: const Color(0xFFFF9100), secondaryColor: const Color(0xFFFFEA00), requiredXp: 450,
  subStages: [
    SubStage(id: 1, title: 'Derivatives 101', questions: [
      Question(id: 'c1q1', question: 'The derivative of x² is:', type: ChallengeType.mcq,
        options: ['x', '2x', '2', 'x³'], answer: '2x', explanation: 'Power rule: d/dx(xⁿ) = n·xⁿ⁻¹. So d/dx(x²) = 2x.'),
      Question(id: 'c1q2', question: 'A derivative tells us the:', type: ChallengeType.mcq,
        options: ['Area under curve', 'Rate of change', 'Maximum value', 'Total sum'], answer: 'Rate of change',
        explanation: 'Derivatives measure how fast a function changes - the slope at any point.'),
      Question(id: 'c1q3', question: 'The derivative of 5x³ is:', type: ChallengeType.mcq,
        options: ['5x²', '15x²', '15x³', '3x²'], answer: '15x²', explanation: 'd/dx(5x³) = 5·3·x² = 15x².'),
    ]),
    SubStage(id: 2, title: 'Partial Derivatives', questions: [
      Question(id: 'c2q1', question: 'For f(x,y) = x²y, ∂f/∂x = ?', type: ChallengeType.mcq,
        options: ['2xy', 'x²', 'y', '2x'], answer: '2xy', explanation: 'Treat y as constant: ∂/∂x(x²y) = 2xy.'),
      Question(id: 'c2q2', question: 'A gradient is a vector of all:', type: ChallengeType.mcq,
        options: ['Values', 'Partial derivatives', 'Maximums', 'Inputs'], answer: 'Partial derivatives',
        explanation: 'The gradient ∇f = [∂f/∂x₁, ∂f/∂x₂, ...] collects all partial derivatives.'),
    ]),
    SubStage(id: 3, title: 'Chain Rule', questions: [
      Question(id: 'c3q1', question: 'Chain rule: if y=f(g(x)), then dy/dx =', type: ChallengeType.mcq,
        options: ['f\'(x)·g\'(x)', 'f\'(g(x))·g\'(x)', 'f(g\'(x))', 'f\'(x)+g\'(x)'], answer: 'f\'(g(x))·g\'(x)',
        explanation: 'Chain rule: derivative of outer × derivative of inner. This IS backpropagation!'),
      Question(id: 'c3q2', question: 'Backpropagation in neural networks uses the:', type: ChallengeType.mcq,
        options: ['Power rule', 'Product rule', 'Chain rule', 'Quotient rule'], answer: 'Chain rule',
        explanation: 'Backprop applies chain rule layer by layer to compute gradients efficiently.'),
    ]),
    SubStage(id: 4, title: 'Optimization', questions: [
      Question(id: 'c4q1', question: 'At a minimum, the derivative equals:', type: ChallengeType.mathSolve,
        answer: '0', explanation: 'At minimum/maximum points, the slope is flat, so derivative = 0.'),
      Question(id: 'c4q2', question: 'A convex function has how many minimum(s)?', type: ChallengeType.mcq,
        options: ['Zero', 'Exactly one', 'Infinitely many', 'Two'], answer: 'Exactly one',
        explanation: 'Convex functions (bowl-shaped) have a single global minimum.'),
    ]),
    SubStage(id: 5, title: 'ML Calculus', questions: [
      Question(id: 'c5q1', question: 'The gradient points in the direction of:', type: ChallengeType.mcq,
        options: ['Steepest decrease', 'Steepest increase', 'No change', 'Random'], answer: 'Steepest increase',
        explanation: 'The gradient points uphill. We go OPPOSITE (negative gradient) to minimize loss.'),
      Question(id: 'c5q2', question: 'Computing gradients for millions of parameters is done by:', type: ChallengeType.mcq,
        options: ['Hand calculation', 'Automatic differentiation', 'Random guessing', 'Lookup tables'],
        answer: 'Automatic differentiation', explanation: 'Autodiff (e.g., PyTorch autograd) computes exact gradients efficiently using computational graphs.'),
    ]),
  ],
);

GameLevel _level5() => GameLevel(
  id: 5, title: 'Regression Ridge', subtitle: 'Linear & Logistic Regression',
  description: 'Build your first ML models from scratch.',
  icon: Icons.show_chart, color: const Color(0xFF00E676), secondaryColor: const Color(0xFF00E5FF), requiredXp: 700,
  subStages: [
    SubStage(id: 1, title: 'Linear Regression', questions: [
      Question(id: 'r1q1', question: 'y = wx + b is the equation for:', type: ChallengeType.mcq,
        options: ['A circle', 'A line (linear regression)', 'A parabola', 'A cube'], answer: 'A line (linear regression)',
        explanation: 'y = wx + b is a line where w is the slope (weight) and b is the y-intercept (bias).'),
      Question(id: 'r1q2', question: 'If w=2 and b=1, what is y when x=3?', type: ChallengeType.mathSolve,
        answer: '7', explanation: 'y = 2×3 + 1 = 7.'),
    ]),
    SubStage(id: 2, title: 'Loss Functions', questions: [
      Question(id: 'r2q1', question: 'MSE stands for:', type: ChallengeType.mcq,
        options: ['Maximum Sum Error', 'Mean Squared Error', 'Minimum Standard Error', 'Mean Simple Estimate'],
        answer: 'Mean Squared Error', explanation: 'MSE = average of (predicted - actual)² across all data points.'),
      Question(id: 'r2q2', question: 'If predicted=5 and actual=3, squared error is:', type: ChallengeType.mathSolve,
        answer: '4', explanation: '(5-3)² = 2² = 4.'),
    ]),
    SubStage(id: 3, title: 'Logistic Regression', questions: [
      Question(id: 'r3q1', question: 'Sigmoid function outputs values between:', type: ChallengeType.mcq,
        options: ['-1 and 1', '0 and 1', '-∞ and ∞', '0 and 100'], answer: '0 and 1',
        explanation: 'Sigmoid σ(x) = 1/(1+e⁻ˣ) squashes any input to the range (0, 1) - perfect for probabilities!'),
      Question(id: 'r3q2', question: 'Logistic regression is used for:', type: ChallengeType.mcq,
        options: ['Regression only', 'Classification', 'Clustering', 'Generation'], answer: 'Classification',
        explanation: 'Despite its name, logistic regression is a classification algorithm (binary classification).'),
    ]),
    SubStage(id: 4, title: 'Regularization', questions: [
      Question(id: 'r4q1', question: 'Overfitting means the model:', type: ChallengeType.mcq,
        options: ['Learns noise in training data', 'Is too simple', 'Needs more parameters', 'Trains too slowly'],
        answer: 'Learns noise in training data', explanation: 'Overfitting = memorizing training data (including noise) instead of learning general patterns.'),
      Question(id: 'r4q2', question: 'L2 regularization adds what to the loss?', type: ChallengeType.mcq,
        options: ['Sum of weights', 'Sum of squared weights', 'Max weight', 'Random penalty'],
        answer: 'Sum of squared weights', explanation: 'L2 (Ridge) adds λ·Σw² to the loss, penalizing large weights to reduce overfitting.'),
    ]),
    SubStage(id: 5, title: 'Evaluation', questions: [
      Question(id: 'r5q1', question: 'Accuracy = correct predictions / total predictions. If 90/100 correct, accuracy is:', type: ChallengeType.mathSolve,
        answer: '0.9', explanation: '90/100 = 0.9 or 90% accuracy.'),
      Question(id: 'r5q2', question: 'Train/test split prevents:', type: ChallengeType.mcq,
        options: ['Slow training', 'Overfitting evaluation', 'Data collection', 'Feature selection'],
        answer: 'Overfitting evaluation', explanation: 'Testing on unseen data gives a realistic estimate of model performance.'),
    ]),
  ],
);

GameLevel _level6() => GameLevel(
  id: 6, title: 'Gradient Gauntlet', subtitle: 'Optimization & SGD',
  description: 'Master how neural networks actually learn through gradient descent.',
  icon: Icons.speed, color: const Color(0xFFFFEA00), secondaryColor: const Color(0xFFFF9100), requiredXp: 1000,
  subStages: [
    SubStage(id: 1, title: 'Gradient Descent', questions: [
      Question(id: 'g1q1', question: 'Gradient descent updates weights by:', type: ChallengeType.mcq,
        options: ['w = w + lr × gradient', 'w = w - lr × gradient', 'w = gradient', 'w = w × gradient'],
        answer: 'w = w - lr × gradient', explanation: 'We subtract because we want to go DOWNHILL (minimize loss). w_new = w_old - learning_rate × gradient.'),
      Question(id: 'g1q2', question: 'If w=5, gradient=2, lr=0.1, new w = ?', type: ChallengeType.mathSolve,
        answer: '4.8', explanation: 'w = 5 - 0.1×2 = 5 - 0.2 = 4.8.'),
    ]),
    SubStage(id: 2, title: 'Learning Rate', questions: [
      Question(id: 'g2q1', question: 'A learning rate too high causes:', type: ChallengeType.mcq,
        options: ['Slow convergence', 'Overshooting/divergence', 'Perfect results', 'No effect'],
        answer: 'Overshooting/divergence', explanation: 'Too high LR makes steps too big, jumping over the minimum and possibly diverging.'),
      Question(id: 'g2q2', question: 'A typical initial learning rate is:', type: ChallengeType.mcq,
        options: ['1.0', '0.001', '100', '0.000001'], answer: '0.001',
        explanation: '0.001 (1e-3) is a common starting LR. Adam optimizer often uses this default.'),
    ]),
    SubStage(id: 3, title: 'SGD vs Batch', questions: [
      Question(id: 'g3q1', question: 'SGD uses how many samples per update?', type: ChallengeType.mcq,
        options: ['All data', 'One sample', 'Half the data', 'None'], answer: 'One sample',
        explanation: 'Stochastic GD uses ONE random sample per update. Mini-batch uses a small batch (e.g., 32).'),
      Question(id: 'g3q2', question: 'Mini-batch size 32 means each step uses:', type: ChallengeType.mcq,
        options: ['32 samples', '32 epochs', '32 layers', '32 features'], answer: '32 samples',
        explanation: 'Batch size controls how many samples are used to compute the gradient per update step.'),
    ]),
    SubStage(id: 4, title: 'Momentum', questions: [
      Question(id: 'g4q1', question: 'Momentum helps SGD by:', type: ChallengeType.mcq,
        options: ['Stopping early', 'Accumulating past gradients for smoother updates', 'Increasing LR automatically', 'Removing gradients'],
        answer: 'Accumulating past gradients for smoother updates',
        explanation: 'Momentum keeps a running average of past gradients, smoothing out noisy updates.'),
    ]),
    SubStage(id: 5, title: 'Adam Optimizer', questions: [
      Question(id: 'g5q1', question: 'Adam combines:', type: ChallengeType.mcq,
        options: ['Momentum + RMSProp', 'SGD + Dropout', 'Batch norm + LR decay', 'L1 + L2'],
        answer: 'Momentum + RMSProp', explanation: 'Adam = Adaptive Moment estimation. Combines momentum (1st moment) with RMSProp (2nd moment).'),
      Question(id: 'g5q2', question: 'Adam is popular because it:', type: ChallengeType.mcq,
        options: ['Needs no hyperparameters', 'Works well with default settings', 'Is the fastest always', 'Uses no memory'],
        answer: 'Works well with default settings', explanation: 'Adam works well out of the box with lr=0.001, β1=0.9, β2=0.999.'),
    ]),
  ],
);

GameLevel _level7() => GameLevel(
  id: 7, title: 'Neural Nexus', subtitle: 'Neural Networks',
  description: 'Build understanding of how artificial neural networks work.',
  icon: Icons.hub, color: const Color(0xFFE040FB), secondaryColor: const Color(0xFF7C4DFF), requiredXp: 1400,
  subStages: [
    SubStage(id: 1, title: 'Perceptron', questions: [
      Question(id: 'n1q1', question: 'A perceptron computes: output = activation(Σ(wi×xi) + b). The b is called:', type: ChallengeType.mcq,
        options: ['Weight', 'Bias', 'Gradient', 'Loss'], answer: 'Bias',
        explanation: 'The bias (b) is an extra parameter that shifts the activation function.'),
      Question(id: 'n1q2', question: 'For inputs [1,2], weights [3,4], bias=1: weighted sum = ?', type: ChallengeType.mathSolve,
        answer: '12', explanation: '1×3 + 2×4 + 1 = 3 + 8 + 1 = 12.'),
    ]),
    SubStage(id: 2, title: 'Activation Functions', questions: [
      Question(id: 'n2q1', question: 'ReLU(x) = max(0, x). What is ReLU(-3)?', type: ChallengeType.mathSolve,
        answer: '0', explanation: 'ReLU outputs 0 for negative inputs: max(0, -3) = 0.'),
      Question(id: 'n2q2', question: 'Why do we need activation functions?', type: ChallengeType.mcq,
        options: ['For speed', 'To add non-linearity', 'To reduce size', 'For encryption'],
        answer: 'To add non-linearity', explanation: 'Without activations, stacked linear layers = one linear layer. Non-linearity lets networks learn complex patterns.'),
      Question(id: 'n2q3', question: 'ReLU(5) = ?', type: ChallengeType.mathSolve,
        answer: '5', explanation: 'max(0, 5) = 5. ReLU passes positive values unchanged.'),
    ]),
    SubStage(id: 3, title: 'Hidden Layers', questions: [
      Question(id: 'n3q1', question: 'A "deep" network has:', type: ChallengeType.mcq,
        options: ['1 layer', 'Many hidden layers', 'Large inputs', 'Fast training'], answer: 'Many hidden layers',
        explanation: 'Deep learning = neural networks with multiple hidden layers between input and output.'),
      Question(id: 'n3q2', question: 'More layers generally allow learning:', type: ChallengeType.mcq,
        options: ['Simpler patterns only', 'More complex/abstract features', 'Less data', 'Faster always'],
        answer: 'More complex/abstract features', explanation: 'Deeper layers learn increasingly abstract representations of the data.'),
    ]),
    SubStage(id: 4, title: 'Backpropagation', questions: [
      Question(id: 'n4q1', question: 'Backpropagation computes:', type: ChallengeType.mcq,
        options: ['Predictions', 'Gradients of loss w.r.t. all weights', 'New data', 'Network architecture'],
        answer: 'Gradients of loss w.r.t. all weights', explanation: 'Backprop computes ∂Loss/∂w for every weight, then optimizer updates weights.'),
      Question(id: 'n4q2', question: 'Forward pass → compute loss → backward pass → update weights. This cycle is called:', type: ChallengeType.mcq,
        options: ['An epoch', 'A training step/iteration', 'Inference', 'Validation'], answer: 'A training step/iteration',
        explanation: 'Each forward+backward+update cycle is one training step. An epoch = all steps to cover the full dataset.'),
    ]),
    SubStage(id: 5, title: 'Training Tips', questions: [
      Question(id: 'n5q1', question: 'Dropout randomly sets some neurons to 0 to prevent:', type: ChallengeType.mcq,
        options: ['Underfitting', 'Overfitting', 'Slow training', 'Data loss'], answer: 'Overfitting',
        explanation: 'Dropout forces the network to not rely on any single neuron, reducing overfitting.'),
      Question(id: 'n5q2', question: 'Batch normalization helps by:', type: ChallengeType.mcq,
        options: ['Sorting data', 'Normalizing layer inputs', 'Removing layers', 'Adding data'],
        answer: 'Normalizing layer inputs', explanation: 'BatchNorm normalizes intermediate outputs, stabilizing and speeding up training.'),
    ]),
  ],
);

GameLevel _level8() => GameLevel(
  id: 8, title: 'ConvNet Canyon', subtitle: 'Convolutional Neural Networks',
  description: 'See how CNNs process images and visual data.',
  icon: Icons.image, color: const Color(0xFF00BCD4), secondaryColor: const Color(0xFF00E676), requiredXp: 1900,
  subStages: [
    SubStage(id: 1, title: 'Convolution Operation', questions: [
      Question(id: 'cn1q1', question: 'A convolution filter slides across the image to detect:', type: ChallengeType.mcq,
        options: ['Colors only', 'Local patterns/features', 'File size', 'Labels'], answer: 'Local patterns/features',
        explanation: 'Convolution filters detect local patterns like edges, corners, and textures.'),
      Question(id: 'cn1q2', question: 'A 3×3 filter has how many learnable parameters (excluding bias)?', type: ChallengeType.mathSolve,
        answer: '9', explanation: '3×3 = 9 weights in the filter that the network learns during training.'),
    ]),
    SubStage(id: 2, title: 'Pooling', questions: [
      Question(id: 'cn2q1', question: 'Max pooling 2×2 on [1,3,2,4] returns:', type: ChallengeType.mathSolve,
        answer: '4', explanation: 'Max pooling takes the maximum value: max(1,3,2,4) = 4.'),
      Question(id: 'cn2q2', question: 'Pooling reduces:', type: ChallengeType.mcq,
        options: ['Number of filters', 'Spatial dimensions', 'Number of layers', 'Training speed'],
        answer: 'Spatial dimensions', explanation: 'Pooling shrinks height and width while keeping the most important information.'),
    ]),
    SubStage(id: 3, title: 'CNN Architecture', questions: [
      Question(id: 'cn3q1', question: 'Typical CNN order: Conv → Activation → Pool → ... → Flatten →', type: ChallengeType.mcq,
        options: ['More Conv', 'Fully Connected (Dense)', 'Pooling', 'Input'], answer: 'Fully Connected (Dense)',
        explanation: 'After extracting features with Conv layers, flatten and use Dense layers for classification.'),
      Question(id: 'cn3q2', question: 'Early CNN layers detect ____, deep layers detect ____:', type: ChallengeType.mcq,
        options: ['Objects, edges', 'Edges, complex objects', 'Colors, sizes', 'Nothing, everything'],
        answer: 'Edges, complex objects', explanation: 'Layer 1 finds edges → Layer 2 finds textures → Deeper layers find eyes, faces, objects!'),
    ]),
    SubStage(id: 4, title: 'Famous CNNs', questions: [
      Question(id: 'cn4q1', question: 'ResNet introduced:', type: ChallengeType.mcq,
        options: ['Dropout', 'Skip/residual connections', 'Pooling', 'Softmax'],
        answer: 'Skip/residual connections', explanation: 'ResNet adds shortcut connections that skip layers, enabling training of very deep networks (100+ layers).'),
    ]),
    SubStage(id: 5, title: 'Transfer Learning', questions: [
      Question(id: 'cn5q1', question: 'Transfer learning means:', type: ChallengeType.mcq,
        options: ['Training from scratch', 'Using a pre-trained model on a new task', 'Transferring data', 'Moving GPUs'],
        answer: 'Using a pre-trained model on a new task', explanation: 'Fine-tuning a model pre-trained on ImageNet for your specific task. Saves time and data!'),
      Question(id: 'cn5q2', question: 'When fine-tuning, we typically freeze:', type: ChallengeType.mcq,
        options: ['Last layers', 'Early layers (feature extractors)', 'All layers', 'No layers'],
        answer: 'Early layers (feature extractors)', explanation: 'Early layers learn general features (edges, textures) useful for any task. Only retrain the later layers.'),
    ]),
  ],
);

GameLevel _level9() => GameLevel(
  id: 9, title: 'Sequence Summit', subtitle: 'RNNs & Attention',
  description: 'Conquer sequential data with recurrent networks and attention.',
  icon: Icons.timeline, color: const Color(0xFF536DFE), secondaryColor: const Color(0xFFE040FB), requiredXp: 2500,
  subStages: [
    SubStage(id: 1, title: 'Sequence Data', questions: [
      Question(id: 's1q1', question: 'Which is sequential data?', type: ChallengeType.mcq,
        options: ['A single image', 'Text/sentences', 'A number', 'A color'], answer: 'Text/sentences',
        explanation: 'Text, audio, time-series, and video are all sequential - order matters!'),
    ]),
    SubStage(id: 2, title: 'RNN Basics', questions: [
      Question(id: 's2q1', question: 'RNNs process sequences by:', type: ChallengeType.mcq,
        options: ['Looking at everything at once', 'Processing one step at a time with memory', 'Randomly sampling', 'Ignoring order'],
        answer: 'Processing one step at a time with memory', explanation: 'RNNs process one token at a time, passing a hidden state (memory) forward.'),
      Question(id: 's2q2', question: 'The vanishing gradient problem makes RNNs struggle with:', type: ChallengeType.mcq,
        options: ['Short sequences', 'Long-range dependencies', 'Small inputs', 'Fast training'],
        answer: 'Long-range dependencies', explanation: 'Gradients shrink exponentially through many time steps, making it hard to learn distant connections.'),
    ]),
    SubStage(id: 3, title: 'LSTM', questions: [
      Question(id: 's3q1', question: 'LSTM stands for:', type: ChallengeType.mcq,
        options: ['Long Short-Term Memory', 'Linear Sequential Training Model', 'Large Scale Text Mining', 'Layered Standard Transfer Method'],
        answer: 'Long Short-Term Memory', explanation: 'LSTMs use gates (forget, input, output) to control information flow, solving the vanishing gradient problem.'),
      Question(id: 's3q2', question: 'The forget gate in LSTM decides what to:', type: ChallengeType.mcq,
        options: ['Remember', 'Discard from memory', 'Output', 'Input'], answer: 'Discard from memory',
        explanation: 'The forget gate outputs values 0-1, where 0 = completely forget, 1 = keep everything.'),
    ]),
    SubStage(id: 4, title: 'Attention Mechanism', questions: [
      Question(id: 's4q1', question: 'Attention lets the model:', type: ChallengeType.mcq,
        options: ['Process faster', 'Focus on relevant parts of input', 'Use less memory', 'Skip training'],
        answer: 'Focus on relevant parts of input', explanation: 'Attention assigns weights to different input positions, focusing on the most relevant ones for each output.'),
      Question(id: 's4q2', question: 'Attention scores are normalized using:', type: ChallengeType.mcq,
        options: ['ReLU', 'Sigmoid', 'Softmax', 'Tanh'], answer: 'Softmax',
        explanation: 'Softmax converts raw attention scores into a probability distribution (sums to 1).'),
    ]),
    SubStage(id: 5, title: 'Seq2Seq', questions: [
      Question(id: 's5q1', question: 'Encoder-Decoder architecture is used for:', type: ChallengeType.mcq,
        options: ['Image classification', 'Sequence-to-sequence tasks (translation)', 'Sorting numbers', 'Data storage'],
        answer: 'Sequence-to-sequence tasks (translation)', explanation: 'Encoder compresses input sequence, decoder generates output sequence. Used in translation, summarization, etc.'),
    ]),
  ],
);

GameLevel _level10() => GameLevel(
  id: 10, title: 'Transformer Throne', subtitle: 'The Transformer Architecture',
  description: 'The final boss: master the architecture behind GPT, BERT & modern AI.',
  icon: Icons.auto_awesome, color: const Color(0xFFFFD700), secondaryColor: const Color(0xFFFF4081), requiredXp: 3200,
  subStages: [
    SubStage(id: 1, title: 'Self-Attention', questions: [
      Question(id: 't1q1', question: 'Self-attention computes relationships between:', type: ChallengeType.mcq,
        options: ['Different models', 'All positions in the SAME sequence', 'Random pairs', 'Only adjacent words'],
        answer: 'All positions in the SAME sequence', explanation: 'Self-attention lets each token attend to all other tokens in the sequence, capturing global dependencies.'),
      Question(id: 't1q2', question: 'Q, K, V in attention stand for:', type: ChallengeType.mcq,
        options: ['Quick, Key, Value', 'Query, Key, Value', 'Queue, Kernel, Vector', 'Quantize, Keep, Validate'],
        answer: 'Query, Key, Value', explanation: 'Query asks "what am I looking for?", Key says "what do I contain?", Value provides the actual information.'),
    ]),
    SubStage(id: 2, title: 'Multi-Head Attention', questions: [
      Question(id: 't2q1', question: 'Multi-head attention runs multiple attention operations in:', type: ChallengeType.mcq,
        options: ['Sequence', 'Parallel', 'Reverse', 'Random order'], answer: 'Parallel',
        explanation: 'Multiple heads attend to different representation subspaces simultaneously.'),
      Question(id: 't2q2', question: 'If we have 8 heads and dimension 512, each head dimension is:', type: ChallengeType.mathSolve,
        answer: '64', explanation: '512 / 8 = 64. The model dimension is split equally among heads.'),
    ]),
    SubStage(id: 3, title: 'Positional Encoding', questions: [
      Question(id: 't3q1', question: 'Why do Transformers need positional encoding?', type: ChallengeType.mcq,
        options: ['To speed up training', 'Because self-attention has no notion of order', 'To reduce size', 'For encryption'],
        answer: 'Because self-attention has no notion of order',
        explanation: 'Unlike RNNs, self-attention treats input as a set. Positional encoding injects order information.'),
    ]),
    SubStage(id: 4, title: 'Transformer Block', questions: [
      Question(id: 't4q1', question: 'A Transformer block contains (in order):', type: ChallengeType.mcq,
        options: ['Conv → Pool → Dense', 'Self-Attention → Add&Norm → FFN → Add&Norm', 'RNN → Attention → Dense', 'Input → Output'],
        answer: 'Self-Attention → Add&Norm → FFN → Add&Norm',
        explanation: 'Each Transformer block: Multi-Head Self-Attention, residual + LayerNorm, Feed-Forward Network, residual + LayerNorm.'),
      Question(id: 't4q2', question: 'GPT-3 has 175 billion:', type: ChallengeType.mcq,
        options: ['Layers', 'Parameters', 'Training examples', 'Attention heads'], answer: 'Parameters',
        explanation: '175B parameters = weights learned during training. This is what makes large language models "large"!'),
    ]),
    SubStage(id: 5, title: 'Modern AI', questions: [
      Question(id: 't5q1', question: 'BERT uses which part of the Transformer?', type: ChallengeType.mcq,
        options: ['Encoder only', 'Decoder only', 'Both', 'Neither'], answer: 'Encoder only',
        explanation: 'BERT = Bidirectional Encoder. GPT = Decoder only. T5 = full Encoder-Decoder.'),
      Question(id: 't5q2', question: 'The "T" in GPT stands for:', type: ChallengeType.mcq,
        options: ['Training', 'Transformer', 'Transfer', 'Token'], answer: 'Transformer',
        explanation: 'GPT = Generative Pre-trained Transformer. You\'ve now mastered the architecture behind modern AI!'),
    ]),
  ],
);
