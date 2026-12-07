Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C19D606A321
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=fhBUpsNN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:in-reply-to:message-id:references:
   mime-version:subject:reply-to:sender:list-id:list-help:
   list-subscribe:list-unsubscribe:list-post:list-owner:
   list-archive;
  bh=puGjpmFG3lKJSyV4eX1drD9gcSxSR5DVoSDs+MwxPNs=;
  b=fhBUpsNN0zrByogAxOM73EeG5o+b+nrQ3B5a1+b0WHnAqSkmyVyDP5SS
   b/1i8KjOfHKsYDh6O3DQkyPSWMDI8y4SUo3frjj68b4XZnvOZYNrw/zDp
   kP5vLzpm4ye6DRuYhFEnswtDLfycC3KSkxBFAPebCpgjc/w4jASBKxvDn
   4=;
X-CSE-ConnectionGUID: QQr7IOmIQfmH4BjH6T/lgg==
X-CSE-MsgGUID: yTiK0JKiQvOMlzPY4PjTRg==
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
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="309224903"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:53:05 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 77E8681B92; Mon,  7 Dec 2026 10:53:04 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 6962281AAC
	for <cocci@sympa.inria.fr>; Mon,  7 Dec 2026 10:53:02 +0100 (CET)
X-CSE-ConnectionGUID: VMa+tztwQECvyoBFPEb+7w==
X-CSE-MsgGUID: UPFlsN8bSwyimTCRaV9MnQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="164941334"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:53:03 +0100
Date: Mon, 7 Dec 2026 10:53:01 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Marco Elver <elver@google.com>
cc: Julia Lawall <Julia.Lawall@inria.fr>, 
    Nicolas Palix <nicolas.palix@imag.fr>, linux-kernel@vger.kernel.org, 
    cocci@inria.fr, kasan-dev@googlegroups.com, 
    Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261123104616.226112-1-elver@google.com>
Message-ID: <c6721824-67ab-629b-8530-4d11adf3af4@inria.fr>
References: <20261123104616.226112-1-elver@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Subject: Re: [cocci] [PATCH v3] coccinelle: locks: Add must_hold.cocci
Reply-To: Julia Lawall <julia.lawall@inria.fr>
X-Loop: cocci@inria.fr
X-Sequence: 3837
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/PeVG130YkyZpSjooQ3l69Q>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 23 Nov 2026, Marco Elver wrote:

> Clang's context analysis treats lockdep_assert_held*() as an assumption
> that the lock is held. A function that asserts instead of being
> annotated with __must_hold() therefore passes the analysis, but its
> callers are never checked.
>
> Add a script that reports functions which assert on all paths that a
> lock is held, where the lock can be named in a function attribute, and
> which are not annotated with __must_hold*(), __releases*(),
> __cond_releases*(), __context_unsafe() or __no_context_analysis. A lock
> can be named if all identifiers in the lock expression are parameters or
> member names, or if it is a global of the form &name or &name.member.
> Functions that mention the lock before asserting it, e.g. to acquire it,
> are skipped.
>
> lockdep_assert_held() passes for any mode, so for it the script cannot
> tell __must_hold() from __must_hold_shared() and reports both.
>
> For example, on v7.4-rc2:
>
>   kernel/locking/rwsem.c:396:1-20: rwsem_del_waiter() asserts &sem->wait_lock is held but lacks __must_hold(&sem->wait_lock) or __must_hold_shared(&sem->wait_lock)
>   kernel/futex/pi.c:919:1-20: fixup_pi_state_owner() asserts q->lock_ptr is held but lacks __must_hold(q->lock_ptr) or __must_hold_shared(q->lock_ptr)
>   drivers/nvme/host/fabrics.c:650:1-20: nvmf_lookup_transport() asserts &nvmf_transports_rwsem is held but lacks __must_hold(&nvmf_transports_rwsem) or __must_hold_shared(&nvmf_transports_rwsem)
>
> Limitations:
>
>  - Annotations on a prototype in another file are not seen; non-static
>    functions are reported with "check prototype".
>  - Annotations are detected textually and are not matched against the
>    asserted lock.
>  - Functions that require a lock without asserting it are not found.
>  - Only lockdep_assert_held{,_write,_read,_once}() and
>    assert_{raw_,}spin_locked() are matched; wrappers such as
>    lockdep_assert_wiphy() are not.
>  - Functions that test the lock expression before the assertion, e.g.
>    __futex_unqueue(), are skipped along with those that acquire it.
>  - &name.member is assumed to be a global.
>  - Lock expressions that contain a cast are skipped.
>  - spatch 1.3 fails to parse functions annotated with __cond_acquires*()
>    or __cond_releases*(), so these are not checked unless a macro file
>    defines these as MACROANNOTATION.
>
> Cc: Bart Van Assche <bvanassche@acm.org>
> Link: https://lore.kernel.org/all/CANpmjNNM=qBJMvBkRu-WbhKA0hnkb_Bk8fyF9DTTsVmENDvZuQ@mail.gmail.com/
> Signed-off-by: Marco Elver <elver@google.com>

Acked-by: Julia Lawall <Julia.Lawall@inria.fr>

Marco, you can take it.

julia

> ---
> v3:
> * Also skip functions annotated with __cond_releases*() (Bart).
> * Keep whitespace between words in the lock expression (Bart).
> * Read each file once, and only record parameters of functions that
>   contain an assertion (Bart).
> * Document that casts and __cond_*() annotated functions are not handled.
>
> v2:
> * Report both __must_hold() and __must_hold_shared() for
>   lockdep_assert_held() (Bart).
> * Fix detection of annotations on prototypes in the same file (Bart).
> * Make "forall" explicit (Bart).
> * Skip functions that mention the lock before asserting it (Bart).
> * Require all identifiers in the lock expression to be parameters or
>   member names; accept &name.member as a global (Bart).
> * Match parameter names and "static" in SmPL instead of with regular
>   expressions (Bart).
> * Also match lockdep_assert_held_once() and assert_{raw_,}spin_locked()
>   (Bart).
> * Document skipped attributes and further limitations.
> ---
>  scripts/coccinelle/locks/must_hold.cocci | 149 +++++++++++++++++++++++
>  1 file changed, 149 insertions(+)
>  create mode 100644 scripts/coccinelle/locks/must_hold.cocci
>
> diff --git a/scripts/coccinelle/locks/must_hold.cocci b/scripts/coccinelle/locks/must_hold.cocci
> new file mode 100644
> index 000000000000..a393d229d2bf
> --- /dev/null
> +++ b/scripts/coccinelle/locks/must_hold.cocci
> @@ -0,0 +1,149 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Find functions that unconditionally assert that a lock is held, but lack
> +/// the corresponding __must_hold() annotation. The compiler's context
> +/// analysis does not check the callers of such functions.
> +///
> +/// Only locks that can be named in a function attribute are reported: either
> +/// all identifiers in the lock expression are parameters or member names, or
> +/// the lock is a global of the form &name or &name.member. Functions that
> +/// mention the lock before asserting it (e.g. to acquire it) are skipped, as
> +/// are functions annotated with __must_hold*(), __releases*(),
> +/// __cond_releases*(), __context_unsafe() or __no_context_analysis.
> +//
> +// Confidence: Moderate
> +// Comments: Annotations on a prototype in another file are not seen; such
> +//	     functions are reported with "check prototype". Annotations are
> +//	     detected textually and are not matched against the asserted lock.
> +//	     Wrappers like lockdep_assert_wiphy() are not handled, nor are
> +//	     lock expressions that contain a cast. Functions annotated with
> +//	     __cond_acquires*() or __cond_releases*() are not parsed unless a
> +//	     macro file defines these as MACROANNOTATION.
> +// Options: --no-includes --include-headers
> +
> +virtual report
> +virtual org
> +
> +@initialize:python@
> +@@
> +
> +import re
> +
> +# All of these imply that the lock is held on entry, or disable the analysis.
> +ATTRS = re.compile(r'__(must_hold|must_hold_shared|releases|releases_shared|'
> +		   r'cond_releases|cond_releases_shared|'
> +		   r'context_unsafe|no_context_analysis)\b')
> +
> +# Parameters and linkage of the functions matched by rule r.
> +params = {}
> +static = set()
> +# The most recently read file: (name, text, lines).
> +src = (None, None, None)
> +
> +def key(pf):
> +	return (pf[0].file, pf[0].line)
> +
> +def missing_must_hold(f, a, E, pf, p):
> +	global src
> +	k = key(pf)
> +	# Drop whitespace, except where it separates two words.
> +	e = re.sub(r'\s+(?=\W)|(?<=\W)\s+', '', E)
> +
> +	# Identifiers that are neither member names nor called functions.
> +	free = re.findall(r'(?<![\w.>])[A-Za-z_]\w*(?!\w*\()', e)
> +	if not (all(i in params.get(k, ()) for i in free) or
> +		re.fullmatch(r'&\w+(\.\w+)*', e)):
> +		return None	# Cannot be named in an attribute.
> +
> +	if src[0] != k[0]:
> +		with open(k[0], errors='replace') as fp:
> +			text = fp.read()
> +		src = (k[0], text, text.splitlines(True))
> +
> +	# Attributes on the definition, or on a prototype in the same file.
> +	hdr = ''
> +	for l in src[2][int(k[1]) - 1:]:
> +		hdr += l
> +		if '{' in l:
> +			break
> +	if ATTRS.search(hdr.split('{')[0]):
> +		return None
> +	for d in re.finditer(r'\b%s\s*\([^;{}]*;' % re.escape(f), src[1]):
> +		if ATTRS.search(d.group(0)):
> +			return None
> +
> +	if a == 'lockdep_assert_held_read':
> +		want = "__must_hold_shared(%s)" % e
> +	elif a == 'lockdep_assert_held':
> +		want = "__must_hold(%s) or __must_hold_shared(%s)" % (e, e)
> +	else:
> +		want = "__must_hold(%s)" % e
> +	return "%s() asserts %s is held but lacks %s%s" % (
> +		f, e, want, "" if k in static else "; check prototype")
> +
> +@r forall@
> +identifier f;
> +identifier a = {lockdep_assert_held, lockdep_assert_held_write,
> +		lockdep_assert_held_read, lockdep_assert_held_once,
> +		assert_spin_locked, assert_raw_spin_locked};
> +expression E;
> +position pf, p;
> +@@
> +
> +f@pf(...)
> +{
> +	... when != E
> +	a@p(E);
> +	...
> +}
> +
> +@prm@
> +identifier f, x;
> +type T;
> +position r.pf;
> +@@
> +
> +f@pf(..., T x, ...) { ... }
> +
> +@script:python@
> +x << prm.x;
> +pf << r.pf;
> +@@
> +
> +params.setdefault(key(pf), set()).add(x)
> +
> +@st@
> +identifier f;
> +position r.pf, ps;
> +@@
> +
> +static f@pf@ps(...) { ... }
> +
> +@script:python@
> +ps << st.ps;
> +@@
> +
> +static.add(key(ps))
> +
> +@script:python depends on report@
> +f << r.f;
> +a << r.a;
> +E << r.E;
> +pf << r.pf;
> +p << r.p;
> +@@
> +
> +msg = missing_must_hold(f, a, E, pf, p)
> +if msg:
> +	coccilib.report.print_report(p[0], msg)
> +
> +@script:python depends on org@
> +f << r.f;
> +a << r.a;
> +E << r.E;
> +pf << r.pf;
> +p << r.p;
> +@@
> +
> +msg = missing_must_hold(f, a, E, pf, p)
> +if msg:
> +	coccilib.org.print_todo(p[0], msg)
> --
> 2.56.1.750.gf70dc682cf-goog
>
>
