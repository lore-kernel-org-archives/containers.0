Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928804;
	b=cd2Jmr8ezJ/40NYY/prH/yfFIxMWyKs1W6Z6eU97Jj9ccgc+1VGEcmcbL+2T+AoEnvlS
	 Q4T4Qkn+sujSF0dxVYWP4sAW6iDuTA7ZdeFPXbs9gprnep71fAQKVGIDZRQ4eIGaubbVD
	 M3Jkk4o7J5v6XWG2l/xIjvW8EUjcUtgMpsDShTHao//hel5cZ6BqNnfsZoWuyD/SWDhk1
	 +pkV20t1qj+WmOHYnFy+SBpULlj75jpitP9Ic9lp6nJxXPUL6l5O4K3jyx/P7nCnZqw+9
	 S8YPfbuJpKQEbrcGlALgGef7XJ1Nb7wUXyAn/Q3QxEmak0GH3aWnNlDKrlKTXXKRXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kPNgLC6w3BmUdiEEg7ovT64cIsHO9aoR4lWi+liqa68=;
	b=qcXzyy0z9bPwsWwKQNzDIAWsvUAqzfI16Ot0BKnAorAovRG8okKbdydZDZWJmyXxTlCS
	 koGs3ssVOI0QSpz/tWYAqL38IAF8ylXs2wX9eA9Sp06FKFYl++BoVoW7o4S/3Q9Rvpq+1
	 WDMaijeRgtTCIc0g0n5LQ1I6R5+zR8ZacbeM/+4iWzbakHvcJmwL9pDasGX9bLRLeCjFa
	 H+06kyRoSlcxjArYAqo/Ct+s6uKEQWglxToRTZ9l85yumepBjfGWAJoaHPcfIX7RJSl3L
	 A+IFA9GCm4up5BzU1RH8oBTex2/C9SIH8tV6lzGmFR95+NtYF68zuw9NXTbDQBh1fvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NakbgmiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 102B8606A325;
	Thu, 10 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NakbgmiB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 01B4A1F00936;
	Thu, 10 Dec 2026 18:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928803;
	bh=kPNgLC6w3BmUdiEEg7ovT64cIsHO9aoR4lWi+liqa68=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NakbgmiBA9JzUzUphikJxzd7COGxX2CcQIGgqJIF4IQeFmvgtHnu2t5Q5CoOsyojG
	 OrC8t5nl/Ck2PJlEK9NoRxxmBwqr+QLMtb+SadtCl8xa/8j07GRYuXDTK4ea092w3L
	 g8WOtgAPsnorthGkBSSdmFZUlYz5NQuotXdkA16gTf+x61cALkCmP+hJ/Kzxc/pgWJ
	 ELo7BDIGyt1I0GvXnry5QYtajZLT+fspvdV8/b3rPLSRlFldFeLgcIZyjmkisNiEF0
	 QGG0qbJz0hmtZAW2LW/lSVplJVMfv0y/qXN6VrLDRS3RZJV/8se0b5E4kEYbAVnpOI
	 TVM88pDWFPsQg==
Date: Thu, 10 Dec 2026 20:53:20 +0200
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
Message-ID: <axr1IIQ1PW3blocC@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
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
In-Reply-To: <axr0NyxXtY4UpjH1@kernel.org>

On Thu, Dec 10, 2026 at 08:49:32PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> > And stop brain-storming solutions on-list.
> 
> Thanks for the response. I'll go this through and improve the test that
> I've been developing for artificial concurrent runs so that the state
> graph has chance to end up some of the conditions. By doing that the
> feature will improve along the way, or shows that it is not feasible.
> 
> I'll make the test itself run with mainline, with runfd, and later on
> with cells.  I can test runfd and cells even  with the same running
> kernel, which gives fourth test target.
> 
> Some of the issues in this patch set that you mentioned have been fixed
> but it is not the main focal point anymore. It can passively improve
> in the process.
> 
> I have a few possible bugs written down that I need recheck outside of
> this feature (or actually source is yet to be confirmed). One of more
> obvious looking I posted already yesterday for vdso/timens, which popped
> up by reading call traces of test, not through failing test. Sent it
> just in case, not 100% sure but at least Sashiko confirmed it.

Or browsing source code while going to through call graph of successful
runs to be exact. Not a merit of the test since I just by chance found
it but good reference point for improving the concurrent version, like
are all the remarks you made.

Br, Jarkko
