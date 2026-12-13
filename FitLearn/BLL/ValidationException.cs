using System;

namespace FitLearn.BLL
{
    public class ValidationException : Exception
    {
        public ValidationException(string message) : base(message) { }
    }
}
