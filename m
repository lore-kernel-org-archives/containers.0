Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533604;
	b=vhNtORhvAfxqs3W+R8o80nSjBawOjqyOBNeE/eTJ1X1H86DvOOBd4BNwLAr6pY//bQtl
	 xNMxtykixU2vps3yNtXDaasx9+qk5JcWwzZYUC5QJD1ASBfbgWGJn5l7iR2CzWYOztBUO
	 KOapX8gaAhB3TYMIusKi8t6cwJp4M0bKtKDesSsUj9Tw5bd0BWwHgDV0fxcUi+D2Ap/q6
	 WTSUG9PU37N5FneacTzGPEyxtGd1vKO7Bv+LN4dWaeiWE9J8U8UxYBAZyf6Cfmw8GIk4C
	 FqDMNbdgqSGIkEJmJSXKJz6J5JZiAXQXpDUz0dOSiC4P8dQydBUdgkBnL8gWvqOv5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3w+D08Nl0BzxoIEkdoy+Cu+fPDQRF9MYg11bEKcIby4=;
	b=f27MEtq8yoczux5jZ+oQL1YlOiCZ2cBSBS/9Ojaksm50bo99JB/D7Fm0Vi1oz7ar8rji
	 rcV7pWRuwzGyG0RWdBEQds+9thIfvlOHtMPcMEm8pGjIlRfT2R4sobOORUg1j2apm3kSX
	 lpT6cUzUglVSIc3mOQ+pIhdEgAvLK/i4NcmEzSq1o6bHkE67MwFQ3T4LD5/h+vO8TKF3F
	 IesekQUjfzZLwQm6QjM2Dw3aeUSKcUOkaT9dTbLlwNL+eYXNnwXxEvEGjxbShi3fK/nPr
	 lrSj9TzBc2SLqg3nKTrU4p62y05hm1aK/GNO1eYDkuBMNTbsYAxMnVMZYYzhjruyvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgbTuLmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8E4CD606A31F;
	Sun,  6 Dec 2026 05:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgbTuLmF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6AD2A1F0092B;
	Sun,  6 Dec 2026 05:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533604;
	bh=3w+D08Nl0BzxoIEkdoy+Cu+fPDQRF9MYg11bEKcIby4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgbTuLmFwsUOlxg3Vy9coRuDFxLzJl9QZ3gHjILJeo6c1R/lt7LL0n1txh2hXN/Ri
	 bMMq2ME+ua7LoXIjL4mYPiF3ojE9zeb3Q704imevfMOX95nzENVcSsmhkASlBMfIwM
	 KTze4YP3m9D8x09MG5nF0BZbxpta+SdCYSdOQhsPnxY40cfDXwR3/OHKnlvV66yD3R
	 pf97HbADgsQksMN62G6Qnrd6tIVvVGeeoH9rozpk9/Ytzfw+9wdOdA4KO9RgFQQpNJ
	 He0klwe06wdVSxH5XMsS+XAV/faPcNffzJdU15ypOqbPI30qYz50PG25pbdjT4j91i
	 jJLiKslm6TYrg==
Date: Sun, 6 Dec 2026 07:06:40 +0200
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
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axTtYKYBL50Ppboc@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
 <axTqOcDc2MuGtrGa@kernel.org>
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
In-Reply-To: <axTqOcDc2MuGtrGa@kernel.org>

On Sun, Dec 06, 2026 at 06:53:17AM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 05:26:32AM +0200, Jarkko Sakkinen wrote:
> > Add a page that pulls in existing kernel-doc and link it from the
> > userspace API index.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> Documentation has been extensively refined:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/plain/Documentation/userspace-api/runfd.rst?h=runfd
> 
> It contains a lot of datasheet type of tabular information and lists for
> checking up things, and is actually a useful guide now to navigate all
> of this.
> 
> The kdoc inclusions from other subsystems than runfd have been removed
> as a result. Also associated kdocs have been rewritten in the style
> and conventions of the respective subsystems.
> 
> The supplemental documentation I added fully supplements it (and more),
> and kdoc-inclusions are only used for runfd API.
> 
> I made these changes because documentation was not in par with the
> implementation anymore, and any interleaving between subsystem
> changes should be wiped away as spotted.
> 
> The documentation contains detailed information of all phases of the
> container life-cycle and various constraints affecting them.
> There's also code examples.

I chose datasheet/spec style format because it is a checkup list for the
patch set. Something is probably wrong if there is a mismatch between
the written assumptions and implementation, and this parity must be
reached and retained.

Anything written to rst applies only to the version at the Git branch,
at most (as I need to actually check that), and future versions of the
patch set (as a precondition).

Br, Jarkko
