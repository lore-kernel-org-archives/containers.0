Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211101;
	b=Yd2Fa82O+hXGjaeeQdy1YCm4snXwOKbkR6XTXnZln5jsrta8CRoAGm2SOYAtcg5KUV/e
	 TBzIgR/QXsiKQsam8zyk/NR1VCEnv3UNwHQhb63zD+LwFAKkkQBZCAfuLvzXBIu2BTWzo
	 d30zkh4y4jbqQPWDEadqXP3H2EAjq7KWpS7yYfoCnH/8oWk15ok3uayXyR/v6DxytC67n
	 7yQjC7q4JrL7AiGaqrmSe4hPAge87r5wSFhY9NTXzBF1Wbh/bPb1M/PRQST8j6Z6CoqZf
	 Z8uT+csigGAKxDEbtcwUtt9q7Oe8WxImxKCFJsI0HwTCtA7IX2kEvSUbMagvMseqzJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p+oB5g9546NBogNNj0oesjx5XKlCNYxh0qgqwzl0a5U=;
	b=cT4U93JWOvV+/7/iazofCXftEABRNHSUTlvWf/v4eXiNEPc4VkzLf3n0FSNK6smmD4Me
	 lRShJm1ggqufEa8lf3H1SqU/eUvv7SVZJxUL99bSA92ovbvUokJmfCeQwcNUN1mYoAwrT
	 1a3flWKLZ0+Pxf6R99QCPV2eB31LhrVevDR79iIjr9THb2qQLbnah3NUZSkqEtxQZqXuW
	 P3mQwTU00WGc3kQJrS86yPiDRWQjtHzoz2DhkE0Tj6UM12N8LK4OYju3XvT4noQi35xju
	 egyWpzgDZOeOx++B9orNCw62oHMh99apDJjgKDcsqJ4voLJWkI8u+GetFFZIQttWggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6bCNQ0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 44ABE606A325;
	Wed,  2 Dec 2026 11:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6bCNQ0C
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 50D911F000C1;
	Wed,  2 Dec 2026 11:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211101;
	bh=p+oB5g9546NBogNNj0oesjx5XKlCNYxh0qgqwzl0a5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n6bCNQ0Clkh7M3LLXH6Gm8A2XGXrdYTxya7s+7xXTsO7P//Bt68J0rM08u8ecOVpL
	 skkXNyXVZmiD5G9/J/O9iPDyaF782DthN9oA1KB15wIzLn3NifgAldyQ7y5VtVvM3z
	 qbNSdKfMjxk55awz4IV0A+YP4y1gT7tBDaYf0NCGfiJB7WNTL3qNmPOC0NtyELPTdf
	 qMFJAs82CAY6HY8FE2glK1+bfdXhBUnojEOVt/AGk9QhKQ2DC1IsSY2+grqcMRresd
	 eRROuQ+0H69CV5KOAs8lwWIAZ957P8jOPLADVVt6KiC0GMalT7gT8wCY/0X/ehRGko
	 k3bo9gwV4Bsrw==
Date: Wed, 2 Dec 2026 13:31:36 +0200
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
Message-ID: <axABmMUfM7FNPbUY@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
 <aw_uHbrZwtRzu1s5@kernel.org>
 <aw_vr8pSdPtBupK9@kernel.org>
 <aw_1N_zn85YSjjRK@kernel.org>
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
In-Reply-To: <aw_1N_zn85YSjjRK@kernel.org>

On Wed, Dec 02, 2026 at 12:38:52PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 02, 2026 at 12:15:16PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 02, 2026 at 12:08:45PM +0200, Jarkko Sakkinen wrote:
> > > On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> > > > And if the patch set won't fly, I'll discard it without second thought.
> > > > 
> > > > I can measure this and if the quantitative facts fight against what I've
> > > > been doing, then I can at least fail with a peaceful mind :-) I also
> > > > proactively want to prove myself wrong, and there are odds that of that
> > > > being a legit outcome. That'd be totally fine by me.
> > > > 
> > > > The topic is complex enough that I rather trust in measurement than
> > > > arguments (including my own ones).
> > > 
> > > I ended up doing a trivial and non-portable wrapper called nsexec-cells,
> > > and instead of deleting kselftest, I ported it to use Cells uAPI via
> > > in-kernel syscalls. The commit was renamed as
> > > 
> > > 	"selftests/cells: Add Cells test suite"
> > > 
> > > The code for kselftest shrunk to about quarter of its old size.
> > > 
> > > I can run it either with Cells-enabled kernel or, with nsexec-enabled
> > > kernel by issuing:
> > > 
> > > 	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh
> > > 
> > > nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
> > > executes syscalls I introduced and pre-existing syscalls, such as BPF
> > > LSM shenanigans, which is a sweet spot complement to what I've created.
> > > 
> > > I've now peaked the source code of Cells a bit but it is not comparable
> > > to my code.
> > > 
> > > My code is not specially awesome kernel code but I mean... Cells is just
> > > across the board quite bad stuff. There's no other way to put it.
> > > 
> > > It's now so that I finished the job; and Mythos finished the slop.
> > > 
> > > So we'll wait for it so that we can let it win this artificially mounted
> > > context :-) Love this reality.
> >   ~~~~~~~
> >   contest
> > 
> > Freudian slip ;-)
> 
> If someone claims that it was done with tears and sweat, it is fine by
> me, and I believe that.
> 
> If someone claims that the quality is actually great and it all makes
> sense, I'd think again about tokenmaxxing, start going to gym and do
> something to recover the cognitive abilities on top of that :-)
> 
> I'm also poet of Claude alike Haikus, so let's put the previous
> paragraph into nutshell:
> 
> 	AI is like a car; but for brains.

My hyperfocus disorder, which makes me "overclock" from time to time, is
something that I retain normally under control but this really just put
me into alert mode i.e., I felt that I need to fix this situation before
anything actually bad happens. Mind the spam but I fixed the thing and
told my non-political engineering opinion about the topic.

I don't feel anything if my patches radiate because of this; as I still
executed the job properly. And I stop my gym break exactly now so that I
can stand better code like this (i.e. taking responsibility of my
hyperfocus disorder, and addressing the issue).

Br, Jarkko
