import { Fragment } from "react";
import Link from "next/link";
import { ArrowRight } from "lucide-react";

const STEPS = [
  {
    number: "1",
    title: "Share your car details",
  },
  {
    number: "2",
    title: "Free inspection & expert offer",
  },
  {
    number: "3",
    title: "Sign, transfer & get paid",
  },
];

export default function ProcessSteps() {
  return (
    <section
      id="how-it-works"
      className="bg-white py-11 sm:py-13 border-b border-[#E6E5E1] scroll-mt-28"
    >
      <div className="max-w-285 mx-auto px-4 sm:px-6 lg:px-8">
        {/* Centered Section Heading */}
        <h2 className="text-center text-[25px] sm:text-[29px] font-bold text-[#111317] tracking-[-0.02em] leading-tight">
          Sell your car in 3 simple steps
        </h2>

        {/* Centered Single-Line Horizontal Stepper */}
        <div className="mt-7 sm:mt-8 flex flex-col md:flex-row items-start md:items-center justify-center max-w-fit md:max-w-none mx-auto gap-3 md:gap-5 lg:gap-6">
          {STEPS.map((step, index) => {
            const isLast = index === STEPS.length - 1;

            return (
              <Fragment key={step.number}>
                <div className="flex items-center gap-3">
                  <span className="w-8 h-8 rounded-full bg-[#9C2F2A] text-white text-[14px] font-bold inline-flex items-center justify-center shrink-0 tabular-nums">
                    {step.number}
                  </span>
                  <span className="text-[15px] sm:text-[15.5px] font-medium text-[#111317] tracking-[-0.01em] whitespace-nowrap">
                    {step.title}
                  </span>
                </div>

                {!isLast && (
                  <>
                    {/* Desktop Horizontal Hairline Connector */}
                    <span
                      className="hidden md:block h-px w-14 lg:w-24 xl:w-28 bg-[#D4D6DC] shrink-0"
                      aria-hidden="true"
                    />
                    {/* Mobile Vertical Hairline Connector */}
                    <span
                      className="md:hidden ml-[15.5px] w-px h-4 bg-[#D4D6DC]"
                      aria-hidden="true"
                    />
                  </>
                )}
              </Fragment>
            );
          })}
        </div>

        <div className="mt-6 text-center">
          <Link
            href="/how-it-works"
            className="inline-flex items-center gap-1.5 text-[13.5px] font-semibold text-[#9C2F2A] hover:text-[#7A221E] transition-colors group"
          >
            <span className="underline underline-offset-4 decoration-[#9C2F2A]/60">
              See full step-by-step selling process
            </span>
            <ArrowRight className="w-3.75 h-3.75 transition-transform duration-150 group-hover:translate-x-0.5" />
          </Link>
        </div>
      </div>
    </section>
  );
}