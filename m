Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928572;
	b=VjPaCWxcOdPU5SioRu8ljJZI/mYjUCA68srE2N62GZDhwlYDVunT3b/Q/MXv0y/kvUNV
	 IcLrmzfHSgYZF5oV2fyttR8hFAVV8k5br/u2LZyQdxc46z0oTr7iSoi8aENhAKq09fQaA
	 vQOz9yQO+KlQRWtQHsRTpNJ9Mo5lZnhvqnCDybXW2eS7z5EYZlV+ibs0wNuST7PvaMl0q
	 PH8c4Fm6o/17f5mZX8FJxBYHdeoePUyUAf/XZAE4p/c05kuBkVcuLC7R831cuWo8by15a
	 IWVbeL/k2RGf01Z8FAm1z0inu+WXUs8PUlo8TtWR8fhRJgUWPhzCR6HRRTpOnygPRrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1KxABoKVCGP2HYEB1ZzO2ZyFHoWz/ePFT5lo9odz4I4=;
	b=TkoahaAto0Nl5DlKTte+e2RYu2AN9H5PZA8tZ1gguGNwQGBoC9f1Z97jfxZVdjd/sH5g
	 yq2OVdnCk57VObyEaVe3FqFp/f62F6THFiNzwLOcz+z9w5n404EEK1oB9H2y4MbdIEmEY
	 wiJfioOt1oXSIPZuHZyrS2Xw2LYU7tqtftI8z91a2BninhymQHF1Myr009Fo/XRQyZJPA
	 B4t9k4k7LB+T1jsjLlxtkADYNHHq7BqnSJffNw/vntFOAbg6iZOzSXp95N5sJKks7QUBd
	 4fBOs8t/w0LgE8WtRmwACfmTunkpKZsoKhU6FkH7xEZFzREa9RFZqJiNcpwdb0VtleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YAhY/j/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0BCC2606A31D;
	Thu, 10 Dec 2026 18:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAhY/j/w
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2CB1A1F0092B;
	Thu, 10 Dec 2026 18:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928571;
	bh=1KxABoKVCGP2HYEB1ZzO2ZyFHoWz/ePFT5lo9odz4I4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YAhY/j/wl3rComu/KAEDAAAMeFqXS484MfZrocdocS9ySuG9DDbvN0A49yxakJ5iO
	 Q20ntG6eD6LyYHKEqQA+UphYeMQQVna2UIv2Vp6343X4fphm2jQtO7b1o2BL0fG1My
	 HFr4QRhT6R4OhIfK9xu/qkXsU3YalB9DUyhuNTLY+ZjIV7O4F5SvuKZ35qIYK5OezH
	 bS8iV31WbJaHsZDy197/BOZW2xaLytQT6Qbe5O16Lef0hYhbwWtMEPeI12RUZ90x9V
	 M9w331AU2+wU9LT9FBtsGQliKxMx43wKFI4Vo5o+J1ptZBZAZA4sQLZV1FtLwlE1wN
	 +85sjk4yUd0aQ==
Date: Thu, 10 Dec 2026 20:49:27 +0200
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
Message-ID: <axr0NyxXtY4UpjH1@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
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
In-Reply-To: <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>

On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> And stop brain-storming solutions on-list.

Thanks for the response. I'll go this through and improve the test that
I've been developing for artificial concurrent runs so that the state
graph has chance to end up some of the conditions. By doing that the
feature will improve along the way, or shows that it is not feasible.

I'll make the test itself run with mainline, with runfd, and later on
with cells.  I can test runfd and cells even  with the same running
kernel, which gives fourth test target.

Some of the issues in this patch set that you mentioned have been fixed
but it is not the main focal point anymore. It can passively improve
in the process.

I have a few possible bugs written down that I need recheck outside of
this feature (or actually source is yet to be confirmed). One of more
obvious looking I posted already yesterday for vdso/timens, which popped
up by reading call traces of test, not through failing test. Sent it
just in case, not 100% sure but at least Sashiko confirmed it.

Br, Jarkko
