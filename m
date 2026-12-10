Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930313;
	b=34tYomqKSTEP9ErNEFay3yCdCy5RiFEthDnNqbL/Zpkbc93DBRHacmt1O+3oGw7Ywv7D
	 VnMUt/LP60Cx9eNTQJUrdGlnq1ixhBWDlTnnLQplzZ8/Wy+BVc/QG0IfeBM52tgb2PN2H
	 mvM5bZszXlkB8fNBVnOnbJaZxfplyEvXTB6Zn1IBJdpucswz2R1dpVWVI5f/4woBSr2oR
	 JrltrfyQ/UAVkzVGY14OvCYzVrBMTavRn4OKC8RLIECanlGy2Xhro0he9Qj5Y/7bMdF9U
	 d2NssJHM5darhtXB8BfaxfelzPUekmXjyxeS7lknGtzeR5G8d5BcWIqsyeXEBuF+TgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=buuupCnWnsLz6jja8alYws49hluiPuXbnktmI1DmyrI=;
	b=NUr5Emep4fOwlIWEHQOPMMVYtV/4tyagEDGiMFr1n+4ykZScCWpxzCCXvIswMrGDmsx4
	 TsBaBvimQTXLYwzy9PmBr4QkPN2d7Vl6kgJy+mGkCqNZXe1VViNNCxm0GQqbdgPuwwMa3
	 UbW0kob/04sKrAY9sFKO+sGKBRRZ0u77p6Pp1crPQ0IfpLPuLxr+KEJq3hDCbtEIvC8E3
	 9qV4iD2e6RIiN3QenwAjEcscyMfEX2x8OynUT30j1VRDfuXKwmdbXV/Do08dsQD1JrG0X
	 MAyAV0Rm8i4ToSOK7o9IUtojFrl9D8LCCuQ1BhJnmXf1/fNzKpPF7uuGGVkAu+vQnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSW4pitH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2D500606A31A;
	Thu, 10 Dec 2026 19:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSW4pitH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BCC11F0092B;
	Thu, 10 Dec 2026 19:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930313;
	bh=buuupCnWnsLz6jja8alYws49hluiPuXbnktmI1DmyrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSW4pitHs3vMqdwhBW+BPUTtC/v+g1WQrrdiQ+uo71W9n2PqkSos5R0OdHCkpA9im
	 0lSDSS/xHzBN6fjBmMP0TQL63ZfrxMr6Yw7v9SiRef5u5c1C1ToH0FsQZvABb33Pbj
	 p1H6twlSJD+I9dakaLJuUyGIdgbQApVHytParAG2Y8LBae8/hAaOGMvn0WJ2Sih02J
	 tnhIuMMpxemkmT4lJb/RKq4Ek6qFn1M98MV6aQqyON7e/qffKbtGmGJRbATKcTJsx1
	 5z6czMjRaW5j53EPJO2TgzE2IdK9sW0OIH8u3dSv9e1mujtGfDJIkFz7JWsAEasYvH
	 zfeYnazdDgt5g==
Date: Thu, 10 Dec 2026 21:18:29 +0200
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
Message-ID: <axr7BcCcQtp38e02@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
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
In-Reply-To: <axr1IIQ1PW3blocC@kernel.org>

On Thu, Dec 10, 2026 at 08:53:24PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 08:49:32PM +0200, Jarkko Sakkinen wrote:
> > On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> > > And stop brain-storming solutions on-list.
> > 
> > Thanks for the response. I'll go this through and improve the test that
> > I've been developing for artificial concurrent runs so that the state
> > graph has chance to end up some of the conditions. By doing that the
> > feature will improve along the way, or shows that it is not feasible.
> > 
> > I'll make the test itself run with mainline, with runfd, and later on
> > with cells.  I can test runfd and cells even  with the same running
> > kernel, which gives fourth test target.
> > 
> > Some of the issues in this patch set that you mentioned have been fixed
> > but it is not the main focal point anymore. It can passively improve
> > in the process.
> > 
> > I have a few possible bugs written down that I need recheck outside of
> > this feature (or actually source is yet to be confirmed). One of more
> > obvious looking I posted already yesterday for vdso/timens, which popped
> > up by reading call traces of test, not through failing test. Sent it
> > just in case, not 100% sure but at least Sashiko confirmed it.
> 
> Or browsing source code while going to through call graph of successful
> runs to be exact. Not a merit of the test since I just by chance found
> it but good reference point for improving the concurrent version, like
> are all the remarks you made.

It would require more time to fully agree or disagree on everything, and
when I do that I use testing route rather than this route. The only part
that I disagree without proper investigation at first is that no effort
was done but it is not relevant and I'm fine for you think to have an
opposite opinion on that. However, I don't think this is 100% true
fact, that's all.

When trying out Chromium it was still nice to be able to easily reorder
the initialization path so that the the end point for namespace
configuration is clone3(). Something is definitely needed to make this
possible. And it does not have to be runfd().

Also the myriad ways people use namespaces improperly is a large mass as
a whole, which cannot be ignored given low cost of exploitation. I'm
more interested on this mass, not proper use of OCI runtimes, and
hopefully we'll get there. I'm not living inside data center, and
at home most "smart" gadgets is part of this myriad category.

Br, Jarkko
