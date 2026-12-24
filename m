Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F7C606A33B
	for <cocci@archiver.kernel.org>; Thu, 24 Dec 2026 10:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=kuOINvBq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:message-id:references:mime-version:
   in-reply-to:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=KxQybVxuVlzfn+ZpMsrdAbW81QwOTDli43FhSus1GhM=;
  b=kuOINvBqiI5bBErC7jGdA/txBA7AIYgxvJwTMPU53XzJlor5O++eq/ss
   lxmldFujCkZZWi64dvd1oAMZSCEjRnxGYaRM4XGSP9XVj9AQb5gDolW+6
   pT8G9iW6qWlVCr49rivD3NyeRibCBv6WqOPXitEu6hjn2o4CpddgFuHlk
   o=;
X-CSE-ConnectionGUID: Qx02YstVT9GkT6M3rCe0uA==
X-CSE-MsgGUID: Fqu17jx5Q4yAQjL7DEM1sg==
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
   d="scan'208";a="311834754"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 24 Dec 2026 11:08:51 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 6F05E8059E; Thu, 24 Dec 2026 11:08:51 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 8C96580E62
	for <cocci@sympa.inria.fr>; Thu, 24 Dec 2026 11:06:43 +0100 (CET)
X-CSE-ConnectionGUID: xJdsIJ4HSUGqUQnJOVohzw==
X-CSE-MsgGUID: 3mYs2flNRD+MwVHMYK6ohQ==
IronPort-SDR: 6b2ceeb2_mDY+/KWGwJ3EB5oEWtIymwem6aVfK6NfTkoVWWLQxKaTreg
 xIZxAx0C7wrbeDeKvbC1NKn/dNvJXwtdjE7+LkA==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0EpAgA87ixrhU4CHoBQCoUagQthMwQLSZQtggQdA5xUg?=
 =?us-ascii?q?1ECAgkBAwENNwsCBAEBAQIEhH4CjikCHgcBBDQTAQIGBQEBAQELAQEBBAEBA?=
 =?us-ascii?q?QIBAQIEAwEBAQECEAEBAQFASYZPDYwaAYEkgSYBAQEBAQEBAQEBAQEBAQEBA?=
 =?us-ascii?q?QEXAg0HdwEBAQM6BgEBMAcBDwsYHBIQRgYLCIMCAYIiAQZLAxG7PoE0gQGCD?=
 =?us-ascii?q?AEBBtwfCYF5AwYVgTiISBwBBW+EbxqDHYFjJxUGgg2BFTWBdYECPoQWhnOCJ?=
 =?us-ascii?q?oEMkCWKLlJ4HANZLAFVExcLBwWBJUMDgQYjSwUtHXopOw8IER5YGwYFEiAqQ?=
 =?us-ascii?q?ENbgRKBA1uBKwwaXQECH0QtFYF1AoJQgSNdAgFGQQ4HRVMJJUMSRyQiCBIJA?=
 =?us-ascii?q?RMaLAqBGjU8CSY/FQxbDAsaBRlHCAILAgxxKBEQEx0cJC8FFyY8GweBDCccG?=
 =?us-ascii?q?hYOAiUGEx8LgQAYBQdmBxUnKHs8ATcVGYEClgyDIzxtECKBYhtWowuCHqEUB?=
 =?us-ascii?q?wOEI4wmlVYzl2qTCZkIjBGBepVlCIVTgX8jgVxyE4MiUAMZD447hFOEKcR5P?=
 =?us-ascii?q?TUCAToCBwIHDgMLhUaMVoFOAQE?=
IronPort-PHdr: A9a23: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
 wGOhmkaEFU=
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:8p7IDK4/N8GNRs5V4gPXwMXXdLJyesId70hD6qm+c3Jom+ij5q
 STdZUgpHrJYVMqM03I9ursBEDtex/hHNtOkO4s1NSZLWvbUQmTTL2KhLGKq1fd8m/Fh41gPM
 xbEpSWZueeMWRH
X-Talos-CUID: 9a23:C9Rv/m/RkeRsOIH4aZ+Vv142FtsEUCH990r/OnKBD0ROdrqVW0DFrQ==
X-Talos-MUID: 9a23:P3IXLAhsKcjgIby5pIzQ38Mpb8JZ+P6gDGY3vdYjpPekEB1TZTCdtWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; 
   d="scan'208";a="166453581"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDHJoroAIiGHJbhLeuVtUfXzp5ltWSxe2k/14t?=
 =?us-ascii?q?UImp3GPRGGMkVt+SSd5ZsCSLX3/vK5Edrom9XjZp0nrl6KZD75lNqAUS?=
 =?us-ascii?q?eyxffpSrrSYFekCDIoDBGrX/2JD0qK79P/Q8p+hHtlNmFsIBFYhh1Emz?=
 =?us-ascii?q?N8BylHClYh37ki3tnO4MYfsA=3D=3D?=
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 11:06:42 +0100
Received: from [167.220.238.211] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xgfiZ-0029OL-3J;
	Thu, 24 Dec 2026 05:06:39 -0500
Date: Thu, 24 Dec 2026 15:36:30 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	tglx@kernel.org, peterz@infraded.org
Message-ID: <ayzuptwQ1I2SjRke@csail.mit.edu>
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
 <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
 <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
X-Loop: cocci@inria.fr
X-Sequence: 3854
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/bIwStr0NvQ9RALAX8hvvvg>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 03:05:43PM +0100, Julia Lawall wrote:
> 
> 
> On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:
> 
> >
> >
> > On 15-12-2026 12:54, Julia Lawall wrote:
> > >
> > >
> > > On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
> > >
[...]
> > >
> > > Hello,
> > >
> > > What is all of the python code doing?  In particular, I wonder why you
> > > need to use python to check for NULL.  And can't you use regexps in the
> > > matching rule to take care of the various endswiths, etc?
> >
> > Thanks for taking the time to look into this, much appreciated.
> >
> > Python is not required for NULL check, it is used for
> > coccilib.report.print_report in report mode. But Python is not strictly
> > required.
> >
> > I used regexps in v1, as Nicolas pointed out it was very slow. Moving away
> > from regexps led to 60x reduction in time required for running this script.
> >
> > Is Python usage not preferred for this? If so, I can redo this. I would like
> > to understand whether this cocci check is useful.
> 
> It's not really in the spirit of Coccinelle to match code as strings using
> python.  But you have a lot of relationships between different things and
> special cases.  I think that doing anything different than what you have
> done would lead to a lot of rules and a lot of redundant endswith calls.
> I think that overall, what you have is probably the best one can do.
> 

Great to see the convergence on the approach for this patch! I have tested it
with my series [1] and the coccinelle script flags the same issues that the
series aims to fix and in addition, the two predown state names (arm/bl:predown
and kernel/nohz:predown) that I decided to leave as is for now. I'll add my
Tested-by to this patch.

Regarding Prasanna's query on "whether this cocci check is useful", I believe
that the motivation for this coccinelle script was based on this series [1]
which identified and addressed CPU hotplug callback name vs state mismatches
across the tree. I had originally used AI to identify such mismatches, but it is
certainly good to have a non-AI based script to re-check the tree for mismatches
later (say after the current merge window is over). So, I think this script is a
useful addition and I'd vote to keep it.

[1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/

Regards,
Srivatsa
