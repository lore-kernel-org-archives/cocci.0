Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC87606A336
	for <cocci@archiver.kernel.org>; Tue, 22 Dec 2026 14:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bOrW05s2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=y97GCYb8APLWAtjBXh/XI0CyvS/wjbet4tqm7ThSsfE=;
  b=bOrW05s2osNbyHk+CwRZZFwkDrOArS3JSXawKA+62JSt/BPrvCheHTDT
   WDyOnX+rDDVlOVVcT1g+CtONZHfFs/WvfaMSSHfRSpn56h7zidjNsedL/
   wvdGdLnC/EaDRpG7mzMkMj/0loV+C1l3eBjZm7PJ9YQaRACqZ9ldnjKGv
   Q=;
X-CSE-ConnectionGUID: 392jD9snRQWsZ4ptR+obcQ==
X-CSE-MsgGUID: d//cccB3S6iAHuomS1E/xQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=cocci-owner@inria.fr; spf=None smtp.helo=postmaster@prod-sympa-app.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  cocci-owner@inria.fr designates 128.93.162.27 as permitted
  sender) identity=mailfrom; client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="cocci-owner@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@prod-sympa-app.inria.fr) identity=helo;
  client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="postmaster@prod-sympa-app.inria.fr";
  x-conformance=spf_only
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311632101"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 22 Dec 2026 15:06:46 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 60D0282290; Tue, 22 Dec 2026 15:06:46 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 5172482231
	for <cocci@sympa.inria.fr>; Tue, 22 Dec 2026 15:02:34 +0100 (CET)
X-CSE-ConnectionGUID: 0wsaFQnLQ7GFtba18rAXCg==
X-CSE-MsgGUID: 6ZFN8T6GRGe5N4/G7jAepQ==
IronPort-SDR: 6b2a82f9_XbtfdP9xQbaQa8emdKbtMrp+NiOgfMDVK3EIn/9DMprU8ms
 pIQvfbPLwEfTuJcXbhWSWhxDN8nc4Oy+TT6PsSg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0EuAADggSprcraaTQ1aHQEBAQEJARIBBQUBgXwIAQsBg?=
 =?us-ascii?q?kCBbDMHCEmEWogbiVkDE5xBgVWBPz0CCwEDAU4BAgQBAQECBIFLgzMCjicCH?=
 =?us-ascii?q?wYBBDAJDgECBgUBAQEBCwEBAQQBAQECAQECBAMBAQEBAhABgQyGTw2MGgGBJ?=
 =?us-ascii?q?FENSAEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBARECDV4BAR0BAQEBAgEREhUIA?=
 =?us-ascii?q?QEuCQEECwsYAgImAgJWBgsIAgEBgn6CIwckJwYCqxcBh1YBAQKKG3qBMoEBg?=
 =?us-ascii?q?gwBAQbcNYFsCRQBgQouAYhHHAEFb4RvGhuDAml6JxUBBYEGgQeBFScOgnc+h?=
 =?us-ascii?q?FiDR4JqgiaBDJpFUngcA1ksAVUTFwsHBYElQwOBBiNLBS0dgSM7DwgRHlgbB?=
 =?us-ascii?q?gUSICpAQ1uBEoEDW4ErJl0BAh9ELRWBdQKCUIEjAlsCAUZBDgdFUwklQxJHJ?=
 =?us-ascii?q?CIIEgkBExosCoEaNTwJJj8VDFsMCAMaBRkmAh8IAgsCDHEoERATHRwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJxwaFg4CJQYTHwuBAhgFB2YHFScobT03CgsZQZZCgyABAYENcisfE?=
 =?us-ascii?q?DoqG6NhgTZooRSELaFnBg8EL5dqkwmZCKNwOYRwgho6gVwzEw8bFYMiUAMZD?=
 =?us-ascii?q?44ihALLWz01PQIHAgcOAwuFRAEBjFaBTgEB?=
IronPort-PHdr: A9a23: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
 4LqpHVFiVoLUQ==
IronPort-Data: A9a23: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
 b7Kq7Ox3l2r
IronPort-HdrOrdr: A9a23:qWnAua3XA1pkHtWK9qe+rgqjBJ4kLtp133Aq2lEZdPWaSL37qy
 ncpoV+6faSskdoZJhAo6H4BEHjKUm3yXcR2+Qs1NiZMzUO1FHYS72KqLGSpQEIeBeRygc+78
 tdmsFFYbWaMbE5t7ee3ODSKbYdKbe8gcOVbKvlrkuFVTsaEZ2I8T0JcTqmLg==
X-Talos-CUID: 9a23:xXAmOW25yVUOwAKQFr29Y7xfQt8+e1PkylPpfGCWFWxgEe2PYG+79/Yx
X-Talos-MUID: 9a23:U/hIyAp9zm5d0CbfAhEez29QGuE43/qBMm8AzLNa/ObbNwV9Iw7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311631413"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDGY/etchAPlybtqx4AI2PLzr3wr+l9yIbeLq+?=
 =?us-ascii?q?MzxVjj9jtv6KpOwbb628nxSnmFFAJ9vBnHqgfxifHkrRd+WUjYxw8xxY?=
 =?us-ascii?q?mT5CTDDXdx8FkfD9Sdh5121cuWOIXvDC1Jh2oCXkT3PO1PC+/wyi3Vdj?=
 =?us-ascii?q?MFm9VPyi/nrMDeaWCR38KOTw=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail2-smtp-roc.national.inria.fr with ESMTP; 22 Dec 2026 15:02:33 +0100
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id ECF5520B7167;
	Tue, 22 Dec 2026 06:02:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com ECF5520B7167
Message-ID: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Date: Tue, 22 Dec 2026 19:32:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infraded.org
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3851
Precedence: list
Precedence: bulk
Sender: cocci-request@inria.fr
X-no-archive: yes
List-Id: <cocci.inria.fr>
List-Help: <https://sympa.inria.fr/sympa/help>, <mailto:sympa_inria@inria.fr?subject=HELP>
List-Subscribe: <https://sympa.inria.fr/sympa/subscribe/cocci>, <mailto:sympa_inria@inria.fr?subject=SUB%20cocci>
List-Post: <mailto:cocci@inria.fr>
List-Owner: <mailto:cocci-request@inria.fr>
List-Archive: <https://sympa.inria.fr/sympa/arc/cocci>
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/z8YMYEG1Qci6j6XNbwqXHQ>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1



On 15-12-2026 12:54, Julia Lawall wrote:
> 
> 
> On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
> 
>> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
>> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
>> suffixes that do not match the cpuhp_state phase they register under.
>>
>> Add a Coccinelle report-mode script to flag mismatches between the
>> registered enum cpuhp_state and the state name suffix.
>>
>> There are several cpuhp_setup_state*() callers intentionally use
>> descriptive names (such as scs:scs_cache or x86/splitlock) without a
>> :<phase> suffix. Flagging every name that lacks a phase suffix produces
>> false-positive noise in make coccicheck. So restrict the check to names
>> that end with a known phase suffix that conflicts with the registered
>> cpuhp_state.
>>
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>> Changes in v2:
>> 1. Expanded the function names instead of using regexp. With this
>> change, the script completes in ~14 seconds while v1 took ~13 minutes in
>> my setup.
>> 2. Suffix ":offline" is also accepted when teardown callback is
>> available and startup is not available.
>>
>>   scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>>   1 file changed, 78 insertions(+)
>>   create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>
>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> new file mode 100644
>> index 000000000000..82d6d4c614d7
>> --- /dev/null
>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> @@ -0,0 +1,78 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>> +//
>> +// Confidence: Medium
>> +// Options: --no-includes
>> +
>> +virtual report
>> +
>> +@r@
>> +expression state, label, invoke, startup, teardown, multi;
>> +position p;
>> +@@
>> +(
>> +  cpuhp_setup_state@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
>> +|
>> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
>> +|
>> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
>> +)
>> +
>> +@script:python depends on report@
>> +state << r.state;
>> +label << r.label;
>> +startup << r.startup;
>> +teardown << r.teardown;
>> +p << r.p;
>> +@@
>> +PHASE_SUFFIXES = (
>> +    ":prepare",
>> +    ":dead",
>> +    ":starting",
>> +    ":dying",
>> +    ":online",
>> +    ":offline",
>> +    ":predown",
>> +)
>> +
>> +s = state.strip()
>> +n = label.strip()
>> +if n.startswith('"') and n.endswith('"'):
>> +    n = n[1:-1]
>> +    expected = None
>> +    if s.endswith(("_PREPARE", "_PREP")):
>> +        expected = (":prepare",)
>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":dead",)
>> +        elif su != "NULL":
>> +            expected = (":prepare",)
>> +        else:
>> +            expected = (":prepare", ":dead")
>> +    elif s.endswith("_DEAD"):
>> +        expected = (":dead",)
>> +    elif s.endswith("_STARTING"):
>> +        expected = (":starting",)
>> +    elif s.endswith("_DYING"):
>> +        expected = (":dying",)
>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":offline", ":online")
>> +        else:
>> +            expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> 
> Hello,
> 
> What is all of the python code doing?  In particular, I wonder why you
> need to use python to check for NULL.  And can't you use regexps in the
> matching rule to take care of the various endswiths, etc?

Thanks for taking the time to look into this, much appreciated.

Python is not required for NULL check, it is used for 
coccilib.report.print_report in report mode. But Python is not strictly 
required.

I used regexps in v1, as Nicolas pointed out it was very slow. Moving 
away from regexps led to 60x reduction in time required for running this 
script.

Is Python usage not preferred for this? If so, I can redo this. I would 
like to understand whether this cocci check is useful.

> Maybe you could provide some examples that illustrate what you are trying
> to match and what are the tricky cases?
> 
> thanks,
> julia

