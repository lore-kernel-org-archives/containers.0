Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206125;
	b=U1RV8k6S4MNfVTddvetpgwTPis5GRr6lh8i0rTSTigEP7cT7877tKbnr/t0F7GFAe5q6
	 1jQZgoT8yQLe/DIqMgzcpij/ROyAAsYcpWl2kH16xSiIPLZ30dehvd/NJh8iE4muV35oR
	 xiqmnPoONHrbXhYW+mtIVxQ0mxOhQK9ZMzb7Qw6Pnlx2RBWqs1q0tTDzFqwWPjaEQUsFy
	 MCF8MnKw/b8jmxKTJ68JkHzGnkdPBmCaKLEoP0UFzGQEBkI6TPRW5r0uMR4I1BWcdZnoH
	 k22qS65cATjV2WLOpXT9/F9svthwFC38ZwOsuhcrhBLvWCHK6XwyZmPnB0cnZ+xil3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206125;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q2Kvc0IYljwYUznE2KORz9nhVyEdkoeblsjTfxwjcc0=;
	b=whcs3oPs6TDNX3lXQ/z4yKdouDHNWMxh4LRGqSN8Ehwm5pLOAaTYCCgMT/grwa2Zcqds
	 /fxbEaYqDtgn1C5UXjX6SOqdKOzr9Vknjdu7OqkocQGklQFQ+e+NZmjFW4HXfC4IIZDF2
	 8FOUMKUs0t72Im8d/bZGnk5q9lJuGmM0rRsUm9tcdTQqSG+89t49Ocy7ID1DswOVZrV1C
	 HAxabGcu3IMmK0GWV3GwTRX8vgeYN5j4afek9Wr3L0Wdl4bCuZKl7xXQeokzkJ7PuMW4s
	 b3Fa+jIzHlwzWCA3fRNPyXwvw67TBtsgCbBYXV6PO/tbX0BvdpglY1zwIl9WLe5KVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6e1WYA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90706606A329;
	Wed,  2 Dec 2026 10:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6e1WYA+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 94DB61F00927;
	Wed,  2 Dec 2026 10:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206123;
	bh=q2Kvc0IYljwYUznE2KORz9nhVyEdkoeblsjTfxwjcc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m6e1WYA+nnCmAsBsTH2haRhLOVbzxu1YlvQw/o9RK+5QXtvYknkCqtNPo9Y8sQd67
	 AihOIZyd9qgPucsVftgtmBVXiiAODlhXHOktOzuaaYdGOqbeupIYd5Qhhhx72JNkQi
	 8582Mb6AI8q6b3O3Wc1qhSAU8AE3jGsZ2er/xsRQ6u0tcefK4QjvpuN9oORwAQuFqS
	 8EAh2CWS7cFtY4Pe5mNm1dMVA5jvV2GIlNRfLIg9Lr7VKqGOkmaxN7l/KekE+huLT+
	 X4CIl6Fv5fyO7JCMJR9YlI+3qPibQM/cs1/LgNtbIm9AUA22H3SGPepyCSS/qbkMIv
	 ewfHq05BbbulA==
Date: Wed, 2 Dec 2026 12:08:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw_uHbrZwtRzu1s5@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw89-6Z7cNQXs_zr@kernel.org>

On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> And if the patch set won't fly, I'll discard it without second thought.
> 
> I can measure this and if the quantitative facts fight against what I've
> been doing, then I can at least fail with a peaceful mind :-) I also
> proactively want to prove myself wrong, and there are odds that of that
> being a legit outcome. That'd be totally fine by me.
> 
> The topic is complex enough that I rather trust in measurement than
> arguments (including my own ones).

I ended up doing a trivial and non-portable wrapper called nsexec-cells,
and instead of deleting kselftest, I ported it to use Cells uAPI via
in-kernel syscalls. The commit was renamed as

	"selftests/cells: Add Cells test suite"

The code for kselftest shrunk to about quarter of its old size.

I can run it either with Cells-enabled kernel or, with nsexec-enabled
kernel by issuing:

	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh

nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
executes syscalls I introduced and pre-existing syscalls, such as BPF
LSM shenanigans, which is a sweet spot complement to what I've created.

I've now peaked the source code of Cells a bit but it is not comparable
to my code.

My code is not specially awesome kernel code but I mean... Cells is just
across the board quite bad stuff. There's no other way to put it.

It's now so that I finished the job; and Mythos finished the slop.

So we'll wait for it so that we can let it win this artificially mounted
context :-) Love this reality.

Br, Jarkko
