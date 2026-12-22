Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B762606A32A
	for <cocci@archiver.kernel.org>; Thu, 24 Dec 2026 10:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EpVLNwz7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=f8ScppRaL/MOJ5O8PCyO2PXzPk/b/fil/FhpJS081/0=;
  b=EpVLNwz7GMM2ConkLxGptEituvdVXdzmEG68RateSoCJCnRy1D+CaliP
   RB2rQeI0RV0GcwshKZ9mfwWB2J76UN1zQMtl47qk5/ci+Rqqf+XY1hPDA
   V414rPNvf85tLuw5VCXjtdvFll29itlkJeJ7uFnS0CNn8TbT/WYMSZfVH
   o=;
X-CSE-ConnectionGUID: X31McAOwTtSBsapjmFMwnw==
X-CSE-MsgGUID: iAMki2khR262CQMdjbP/QA==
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
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; 
   d="scan'208";a="311834690"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 24 Dec 2026 11:08:48 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 4EDFF81660; Thu, 24 Dec 2026 11:08:48 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 5260B82299
	for <cocci@sympa.inria.fr>; Tue, 22 Dec 2026 16:32:40 +0100 (CET)
X-CSE-ConnectionGUID: C5ahd7NnRv+aSf1/uPFfJg==
X-CSE-MsgGUID: +JJSuQqmSR2MicjZ8DWPRA==
IronPort-SDR: 6b2a9818_LkHpmPz27bd0A72wEKs1tr/+SSzk+uTg2jPWxlRNMHbNYMP
 OJNYoEAM/vBRgHUo91zjrDvOVabNzjZzHwp8JNQ==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0E2AABclyprcraaTQ1aHQEBAQEJARIBBQUBgXwIAQsBg?=
 =?us-ascii?q?kCBbDMHCEmEWogbiVkDE5xBgVWBPz0CCwEDAU4BAgQBAQECBIFLgzMCjicCH?=
 =?us-ascii?q?wYBBDAJDgECBgUBAQEBCwEBAQQBAQECAQECBAMBAQEBAhABgQyGTw2MGoElU?=
 =?us-ascii?q?Q1IAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBEQINXgEBHQEBAQECARESFQgBA?=
 =?us-ascii?q?S4CBwEECwsYAgImAgJWBgsIAgEBgn6CIwckJwYCqxEBh1YBAQKKG3qBMoEBg?=
 =?us-ascii?q?gwBAQbcNYFsCRQBgQouAYhHHAEFb4RvGhuDAml6JxUBBYEGgQeBFScLA4J3P?=
 =?us-ascii?q?oRYg0eCaoImgQyaRVJ4HANZLAFVExcLBwWBJUMDgQYjSwUtHYEjOw8IER5YG?=
 =?us-ascii?q?wYFEiAqQENbgRKBA1uBKyZdAQIfRC0VgXUCglCBIwJbAgFGQQ4HRVMJJUMSR?=
 =?us-ascii?q?yQiCBIJARMaLAqBGjU8CSY/FQxbDAgDGgUZJgIfCAILAgxxKBEQEx0cJC8FF?=
 =?us-ascii?q?yY8GweBDCccGhYOAiUGEx8LgQIYBQdmBxUnKG09NwoLGUGWQoMgAQGBDXIrH?=
 =?us-ascii?q?xA6KhujYYE2aIt7lRmELaFnBg8EL5dqkwmZCKNwOYRwgho6gVwzEw8bFYMiU?=
 =?us-ascii?q?AMZD44ihALJOD01PQIHAgcOAwuFRAEBjFaBTgEB?=
IronPort-PHdr: A9a23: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
 eRjsz9CfnUcEf8rqeht7UQzJ6KLyCeyitZ+
IronPort-Data: A9a23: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
 J8ve1aw3g==
IronPort-HdrOrdr: A9a23:xYs/wa3VCScJBNBy5h54ygqjBJ4kLtp133Aq2lEZdPWaSL37qy
 ncpoV+6faSskdoZJhAo6H4BEHjKUm3yXcR2+Qs1NiZMzUO1FHYS72KqLGSpQEIeBeRygc+78
 tdmsFFYbWaMbE5t7ee3ODSKbYdKbe8gcOVbKvlrkuFVTsaEZ2I8T0JcTqmLg==
X-Talos-CUID: =?us-ascii?q?9a23=3An1dVPGh7Aa0h6twoFhnhfMO6RjJuWSDUzHuPBUm?=
 =?us-ascii?q?CFyVgc7PMDkKo1q1GnJ87?=
X-Talos-MUID: 9a23:StZQxATH9LnqgcaORXSvphNZKf5x5p+UUmUMmpc06+W7DRZZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311645732"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDEY57YoLpcpwiyZk/vDVjp/skFfo/f6btRUO4?=
 =?us-ascii?q?0hzr3o47u4+ExjyP0NGKTDAFpsGNmzkSwQXm+QAT7L6yWLPxRgWuwFTf?=
 =?us-ascii?q?RX91sSbtaeP9tPydUE5mXPM/fGe4n4OfOmrhsXLEKzmiE0nkeXirrM0j?=
 =?us-ascii?q?wsS2aLtC5JhNbzcy3K0Acr6g=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail2-smtp-roc.national.inria.fr with ESMTP; 22 Dec 2026 16:32:39 +0100
Received: from [192.168.1.10] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 372ED20B7169;
	Tue, 22 Dec 2026 07:32:35 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 372ED20B7169
Message-ID: <1c6620e0-f7c4-4dea-9532-79c44e6a29a7@linux.microsoft.com>
Date: Tue, 22 Dec 2026 21:02:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
 <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
 <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3852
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/yEU1SktH4S4qat4vlbK0fw>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1



On 22-12-2026 19:35, Julia Lawall wrote:
> 
> 
> On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:
> 
>>
>>
>> On 15-12-2026 12:54, Julia Lawall wrote:
>>>
>>>
>>> On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
>>>
>>>> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
>>>> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
>>>> suffixes that do not match the cpuhp_state phase they register under.
>>>>
>>>> Add a Coccinelle report-mode script to flag mismatches between the
>>>> registered enum cpuhp_state and the state name suffix.
>>>>
>>>> There are several cpuhp_setup_state*() callers intentionally use
>>>> descriptive names (such as scs:scs_cache or x86/splitlock) without a
>>>> :<phase> suffix. Flagging every name that lacks a phase suffix produces
>>>> false-positive noise in make coccicheck. So restrict the check to names
>>>> that end with a known phase suffix that conflicts with the registered
>>>> cpuhp_state.
>>>>
>>>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>>>> ---
>>>> Changes in v2:
>>>> 1. Expanded the function names instead of using regexp. With this
>>>> change, the script completes in ~14 seconds while v1 took ~13 minutes in
>>>> my setup.
>>>> 2. Suffix ":offline" is also accepted when teardown callback is
>>>> available and startup is not available.
>>>>
>>>>    scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>>>>    1 file changed, 78 insertions(+)
>>>>    create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>>>
>>>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> b/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> new file mode 100644
>>>> index 000000000000..82d6d4c614d7
>>>> --- /dev/null
>>>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> @@ -0,0 +1,78 @@
>>>> +// SPDX-License-Identifier: GPL-2.0-only
>>>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>>>> +//
>>>> +// Confidence: Medium
>>>> +// Options: --no-includes
>>>> +
>>>> +virtual report
>>>> +
>>>> +@r@
>>>> +expression state, label, invoke, startup, teardown, multi;
>>>> +position p;
>>>> +@@
>>>> +(
>>>> +  cpuhp_setup_state@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
>>>> +|
>>>> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
>>>> +|
>>>> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup,
>>>> teardown, multi)
>>>> +)
>>>> +
>>>> +@script:python depends on report@
>>>> +state << r.state;
>>>> +label << r.label;
>>>> +startup << r.startup;
>>>> +teardown << r.teardown;
>>>> +p << r.p;
>>>> +@@
>>>> +PHASE_SUFFIXES = (
>>>> +    ":prepare",
>>>> +    ":dead",
>>>> +    ":starting",
>>>> +    ":dying",
>>>> +    ":online",
>>>> +    ":offline",
>>>> +    ":predown",
>>>> +)
>>>> +
>>>> +s = state.strip()
>>>> +n = label.strip()
>>>> +if n.startswith('"') and n.endswith('"'):
>>>> +    n = n[1:-1]
>>>> +    expected = None
>>>> +    if s.endswith(("_PREPARE", "_PREP")):
>>>> +        expected = (":prepare",)
>>>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>>>> +        su = startup.strip()
>>>> +        td = teardown.strip()
>>>> +        if su == "NULL" and td != "NULL":
>>>> +            expected = (":dead",)
>>>> +        elif su != "NULL":
>>>> +            expected = (":prepare",)
>>>> +        else:
>>>> +            expected = (":prepare", ":dead")
>>>> +    elif s.endswith("_DEAD"):
>>>> +        expected = (":dead",)
>>>> +    elif s.endswith("_STARTING"):
>>>> +        expected = (":starting",)
>>>> +    elif s.endswith("_DYING"):
>>>> +        expected = (":dying",)
>>>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>>>> +        su = startup.strip()
>>>> +        td = teardown.strip()
>>>> +        if su == "NULL" and td != "NULL":
>>>> +            expected = (":offline", ":online")
>>>> +        else:
>>>> +            expected = (":online",)
>>>> +
>>>> +    if expected and n.endswith(PHASE_SUFFIXES) and not
>>>> n.endswith(expected):
>>>> +        coccilib.report.print_report(p[0],
>>>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix
>>>> {expected})")
>>>
>>> Hello,
>>>
>>> What is all of the python code doing?  In particular, I wonder why you
>>> need to use python to check for NULL.  And can't you use regexps in the
>>> matching rule to take care of the various endswiths, etc?
>>
>> Thanks for taking the time to look into this, much appreciated.
>>
>> Python is not required for NULL check, it is used for
>> coccilib.report.print_report in report mode. But Python is not strictly
>> required.
>>
>> I used regexps in v1, as Nicolas pointed out it was very slow. Moving away
>> from regexps led to 60x reduction in time required for running this script.
>>
>> Is Python usage not preferred for this? If so, I can redo this. I would like
>> to understand whether this cocci check is useful.
> 
> It's not really in the spirit of Coccinelle to match code as strings using
> python.  But you have a lot of relationships between different things and
> special cases.  I think that doing anything different than what you have
> done would lead to a lot of rules and a lot of redundant endswith calls.
> I think that overall, what you have is probably the best one can do.

Thanks.

> thanks,
> julia
> 
>>
>>> Maybe you could provide some examples that illustrate what you are trying
>>> to match and what are the tricky cases?
>>>
>>> thanks,
>>> julia
>>
>>

