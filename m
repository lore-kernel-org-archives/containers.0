Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991101;
	b=4K/SFRJVl3YqdgsyyXYO37V3yqN0GYk9VcY5T9+AvYOaFNs0TClW4Nwnbb2FMJ7bcrs8
	 qWegRM/zoOHTbZfEmKq5tu1TtLg+3GhdgOlBhPvsgOa9efL0HqzaRflNXS/PiK0omF3/2
	 JPeVTVyOOWpxJgv6WVtSl0PXEreAhoEclB/CgL/WpYcSLoEfOy1viFLCGZNYe/oHbvU6l
	 uT6lEsVmQCERovZMXlUzhwbkzlMOpWqbpxoOtkl7Aj9wrckjJ26vp2J+OYVhbx2nQNbNy
	 p9N9zkuUFDvshkToiZHQAFATo1+04JvtmdGzF3gLeA2smAUcZIr3JU4wqbsQgVC5brg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fmgqzfDG56rcFi/zIhaQVJOH/buSFKjPXK4LK1o78U8=;
	b=ZAWTVX6CvEO0p7E32hkvDCdYuWUVfLjTR2BsiWOnh3scmNU9JjHefsFEAZI6e52r3I9Q
	 gLU3I+s9vgN5g6sxgrgCes91b0ZzgyojtqCQzkPURjwkt7thhGjQxtDH1ewlTgDU6Izl+
	 UKjicNDLGEWFbe+NQnQlehJbjfrz+XJM9NaHPzScERQ5JHPoGysMoIhgNeF0jiX1DEKRN
	 U9xyQkDJo6rjwF+sJKRi2hy/9CDs5Hv91If2WjRCjgRu0sEKXhBG1gMlLoYBRf4PRZass
	 pcGVlH5WvizoZPC1PHkgPI25NeRipYkwWuOO38LY1yARL4TcAj5ilGUAlw34gxM2Ilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzDmqSnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 47165606A32F;
	Fri, 11 Dec 2026 12:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzDmqSnY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 442A81F0092B;
	Fri, 11 Dec 2026 12:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991100;
	bh=fmgqzfDG56rcFi/zIhaQVJOH/buSFKjPXK4LK1o78U8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzDmqSnYmCSIhPafJXnRggmGVUWLoo3FySiGWqB51GZE7+eCbQkgCiVUGOAcn2FJY
	 AktDZI8bdR5c5PPnA/EDz/qbyqRjlYeVXVWTif3U3V1v3mocpoDg3d3R64pojNaw0M
	 +MYYa7S/BpqupMn51x8v9WTYRrSFxJcOY8s01/PqIYIl+oM1YbfiJbZbkb+fIK0NSP
	 rInG3psdIBMYWqEfmVSbVt3+fAxcH1dx+Awi+4wL+7qjOyVGUANwGA59XLHh5bBATs
	 JVHHtv35oNcZB8kG56+n8Hh/7pp0isELvPNgazPU8TVO5UGcy64LYNQytLJo+rKopq
	 uopubRiwBBUcQ==
Date: Fri, 11 Dec 2026 14:11:37 +0200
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
Message-ID: <axvoeawj1Ct2MGaF@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
 <axr7BcCcQtp38e02@kernel.org>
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
In-Reply-To: <axr7BcCcQtp38e02@kernel.org>

On Thu, Dec 10, 2026 at 09:18:29PM +0200, Jarkko Sakkinen wrote:
> > Or browsing source code while going to through call graph of successful
> > runs to be exact. Not a merit of the test since I just by chance found
> > it but good reference point for improving the concurrent version, like
> > are all the remarks you made.
> 
> It would require more time to fully agree or disagree on everything, and
> when I do that I use testing route rather than this route. The only part
> that I disagree without proper investigation at first is that no effort
> was done but it is not relevant and I'm fine for you think to have an
> opposite opinion on that. However, I don't think this is 100% true
> fact, that's all.

I'll do something harmless to work as progress meter that can be checked
or ignored that I'll retain in 'runfd' branch and update when there is
need to add an entry, or fix an existing entry:

1. validate.c: this will have deterministic tests for review comments
   starting from 2017 up to your response. It exposes couple of aspects:

   1. If the test captures the review issue, then it is evidence
      (note: not using the word 'proof') that review comment having
      been addressed.
   2. If the test does not capture the review issue, then it is
      evidence that I've failed to capture the gist of an issue.

   This way the effort is exposed and open for critique. It can be
   always checked from tools/testing/selftests/runfd/validate.c at
   'runfd' branch.
2. stress.c: the stress test which I'll. I'm working on improving the
   state graph model, and making it progressively more concurrent,
   and doing more dynamic stuff like live mounts etc.

   The approach is to try to do recovery on expected failure like it
   was real software instead of unit test alike assert style. This
   provides more interesting data from expected failures.

   I'm right now uppgrading the test to have runfdless containers,
   so that I can run it with a mainline or distribution kernel.

This way I can occasionally revisit this branch, and if someone wants
re-use or upgrade  e.g., NS_SET_IDMAP, then validation.c can be
referenced to check its status.

I'd believe these are for common good and fairplay goals that cannot
cause any harm whatsoever. This is what I'll do and submit bug fixes
if found during the process.

Br, Jarkko
