Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992201;
	b=LE0jDl5QTlX5Aa76E+p7XSGKw594n+4HqItoWGxSBdLJkDFz6BA1sbdnkD8TjopyQ/R0
	 GrTAZYEALQNulictlDvCFNZhlF1paFYFipgZiCEv1JOBXHdV7A1yeosf/G6m2QXfZYQ7U
	 jCZ92e2hl6bqvKe953J7D8Kzhe7oHE+d3LTCj7QopVWvheem62qbY+TB9oKu94274eo4p
	 LAVknsyhfGlbwb2nzWkUwt1Lawg0hVoaN/k4GQg6p6vrnf9BFUacuSW4YoLkLXgrFAwqy
	 5QBQ/yB9iznJdGJ6xs7VTeOfUDRgB2wElnXuJunz2p+9kQ1eR/HkeNeXkOgbTGfA9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992201;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9TQrhWwXaP3b6BbWjaYbDe8ylV/fJqg8XgZYW8VS874=;
	b=wjUUthiovQ//mGCeDEut+39Sv0jQkla/ArMoAz8FFjepw8MmgCRo+4Pe4ksizSxlxUqv
	 Nq8GrpOqda0x04V29QjrFKYslw3r9RAtY0+oeql+ihvTNIP4PEmbrZ9VP8knaZhE0Ah7O
	 uoNAl+atXZinQQ7yagJuEd1wgqJZAN36VLYsyKQVqv+uC99mFARvuSpBmkemSLXjhQLgX
	 s6R7Kh3UzSvUhkckdLXE9it2YGE3sS5E3cE+w6g/rQpnpOPca2j1JFLX6x7y/Wjx5LbLA
	 3iTwc8Q/ZrN8wS3UJzTuK9TTVhT+o6j/vugJMUtw1d+2owYHucQk03MiRcf47n/Voww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGwY1yRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C15C4606A32E;
	Fri, 11 Dec 2026 12:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGwY1yRy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B96EC1F0093B;
	Fri, 11 Dec 2026 12:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992201;
	bh=9TQrhWwXaP3b6BbWjaYbDe8ylV/fJqg8XgZYW8VS874=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YGwY1yRyq3k2+5vcgmfODNQ7SY/Ubl/wKgdVGWeuN0vTe4afDShmPHPRwFQ2zgwSB
	 r+jhhmmv2/PTazqDcd82ZyGmbsIJYJ8vB5G06H3G0HRFR/mmPcNiiWVc2mjtkNVM8c
	 L0OUfjE/fEa1n8FEJn7kpU48nBKIH5trSFtRGpFKjpqD8ZPiPs/Kh8J3yGJHAptMBP
	 SzCwM5zzi8sWLeam+amJKbyTL7uRiwcTSruLETQcrTbrvguAr8Yd9nnuL7jb9CXazX
	 9OAt5hAPb+XN/haWXValbNyCvGDZ3tMX13w8VVZTLKdg5J2jfxBnkQlhxZoKuCpy6/
	 v1qmtYR5K0isA==
Date: Fri, 11 Dec 2026 14:29:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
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
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axvsxUYFC5hmWSwa@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
 <axr7BcCcQtp38e02@kernel.org>
 <axvoeawj1Ct2MGaF@kernel.org>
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
In-Reply-To: <axvoeawj1Ct2MGaF@kernel.org>

On Fri, Dec 11, 2026 at 02:11:41PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 09:18:29PM +0200, Jarkko Sakkinen wrote:
> > > Or browsing source code while going to through call graph of successful
> > > runs to be exact. Not a merit of the test since I just by chance found
> > > it but good reference point for improving the concurrent version, like
> > > are all the remarks you made.
> > 
> > It would require more time to fully agree or disagree on everything, and
> > when I do that I use testing route rather than this route. The only part
> > that I disagree without proper investigation at first is that no effort
> > was done but it is not relevant and I'm fine for you think to have an
> > opposite opinion on that. However, I don't think this is 100% true
> > fact, that's all.
> 
> I'll do something harmless to work as progress meter that can be checked
> or ignored that I'll retain in 'runfd' branch and update when there is
> need to add an entry, or fix an existing entry:
> 
> 1. validate.c: this will have deterministic tests for review comments
>    starting from 2017 up to your response. It exposes couple of aspects:
> 
>    1. If the test captures the review issue, then it is evidence
>       (note: not using the word 'proof') that review comment having
>       been addressed.
>    2. If the test does not capture the review issue, then it is
>       evidence that I've failed to capture the gist of an issue.
> 
>    This way the effort is exposed and open for critique. It can be
>    always checked from tools/testing/selftests/runfd/validate.c at
>    'runfd' branch.
> 2. stress.c: the stress test which I'll. I'm working on improving the
>    state graph model, and making it progressively more concurrent,
>    and doing more dynamic stuff like live mounts etc.
> 
>    The approach is to try to do recovery on expected failure like it
>    was real software instead of unit test alike assert style. This
>    provides more interesting data from expected failures.
> 
>    I'm right now uppgrading the test to have runfdless containers,
>    so that I can run it with a mainline or distribution kernel.
> 
> This way I can occasionally revisit this branch, and if someone wants
> re-use or upgrade  e.g., NS_SET_IDMAP, then validation.c can be
> referenced to check its status.
> 
> I'd believe these are for common good and fairplay goals that cannot
> cause any harm whatsoever. This is what I'll do and submit bug fixes
> if found during the process.

And it is even formally a good faith approach because if there is a
mainline race bug or anything, and I'm able to fix it, that formally
makes runfd *less useful*, and that is exactly my target here. I.e.,
in order to be critical, you have to find a way to be offensive
against your own feature.

Br, Jarkko
