Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074048;
	b=EH8ONQ0Vv1BUeWiuKHksAswDtYyMvV45VjtTz6Lu3B/mDiiDkzZGcVIl18qBHE0AIqBW
	 J55D8cm/zPMjRh+vZfNiAYiKron0DiyjEVK5ZWmRZuqZ3UD7REcjCtTJyP95j5PqPMJ58
	 oRQtlce/jBGCnYMX7mTen8n6R2q0rXjeITUltyc6Dhj1ecoh/AiDShdHLhH5xUO7YndHC
	 IFe8dXrr2qpfwnIh3DIw7YCIsIIoRB5knJv8X1CkHtJf0vgk6/hEBCBhSbOi0hGuSL21a
	 wY8TCezb5Tmsq92eHsY0Ue8AlBVwOPfp26pEJDgUIy2dwlYllwgKarXFuoyGeiuBOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4jSGok2b99fg5nSMrs+f36lJycevT2zu+4uF1IX+Wy4=;
	b=CErdZjYad9+dJk1l8fd6tE7Yh7/h/Ya0zybjK9Sk3lNlA5SNjIhhhrhxRw6uor7OYteg
	 D78zblZkmlPvJq3/BiYapqZ/nPpXa4oAmPGgbDHEurgfbQ15ZUgDx65HzxLE2svEr0o/X
	 kxUT/koi5fDiv6BHEE6i9w2U+0H6hOoCjDlahgkE8KH1BhmwZe9fpyAX4ysxHvEA6JIuM
	 8yV0UHuNveMlkYyIwO8uJGG+5w2ecOf3nWwTX9clq/Jq0zY6RSazEaIMsuxI7ErJ6Lbyx
	 fgBnyZZ1HIiAgbSfGfdvNke8JOtGecg/t21YePqfSvfJmPNiQreBvrjSXGSfyXbyIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHqrk78c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 974AE606A325;
	Sat, 12 Dec 2026 11:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHqrk78c
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 65D8F1F00936;
	Sat, 12 Dec 2026 11:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074048;
	bh=4jSGok2b99fg5nSMrs+f36lJycevT2zu+4uF1IX+Wy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PHqrk78cigOhyNcw5muqqQph3HxnST75FM82foQQxW18DfyypsXHhBirD4OB9vJp9
	 OcLxqvloHexuPMjg+nJjlsMOpr1ckgeEotRfnEuCtek4tXp8b9xMXsQgaz5Je/7vQg
	 R26XfuUJcw0vwh9jAhYLTR9iXSFFre7Xu5i9kkT82z1+fl45QlFtoDEtQlERjXzj91
	 TbK+3+T3T3tM4K4NBtwUZfLXv7f/kjZ7mWcGjS96Du6Is5+Izt6t91zk6XdqWx44ly
	 AAON6QmLCFSxhylcLAmepjRgqs24TVXwGyHtvyZRxJ4tZlk6XUiDCtTtozIYVIbsnw
	 R/Lr2EUU0zfAQ==
Date: Sat, 12 Dec 2026 13:11:02 +0200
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
Subject: Re: [RFC PATCH v12 28/30] selftests/runfd: A model-based kselftest
Message-ID: <ax0rxlSXK588fGt_@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-29-jarkko@kernel.org>
 <ax0lyGNDYdKzEm7R@kernel.org>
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
In-Reply-To: <ax0lyGNDYdKzEm7R@kernel.org>

On Sat, Dec 12, 2026 at 12:45:32PM +0200, Jarkko Sakkinen wrote:
> Progress is made when the last index in the errata increases.

Silently for the time being but it can be revisited at 

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=runfd

I'll only make updates to this branch with a reasonable explanation to
add to the errata and validation test. Further, when I update the code
or errata, I'll likely sanity check and correct also runfd.rst, if
there is any need for this.

Rebasing the branch at least is definitely worth of the time investment.
And neither making errata-documented considered updates occasionally
sounds such a bad idea.

It's not perfect but at least it is small enough that the ways that
runfd is bad can be pointed out with a stick, and the implementation
can be radiated through.

Br, Jarkko
